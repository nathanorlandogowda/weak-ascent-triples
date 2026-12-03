/* Callan and Mansour, Discrete Math. 348 (2025) 114438, doi:10.1016/j.disc.2025.114438, Conjecture 1.2 (WAS2 = 59, WAS3 = 150).
 * Count weak ascent sequences of length n avoiding a set B of length-3 patterns, by DFS.
 * Weak ascent sequence: w1 = 0, w_i <= 1 + #{j < i-1 : w_j <= w_{j+1}}.
 * Pattern p = p1p2p3 (normalised word over {0,1,2}) occurs if there are i<j<k with (w_i,w_j,w_k) order-isomorphic to p.
 * usage: was N pat1 [pat2 ...]  -> prints |A_n(B)| for n = 1..N
 *        was N all2 / all3       -> prints the sequence for every pair / triple (one line each) */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#define MAXN 40
static const char *PATS[13] = {"000","001","010","011","012","021","100","101","102","110","120","201","210"};
static int np, pat[8][3];
static int N, w[MAXN];
static long long cnt[MAXN + 1];
static int cmp3(int a, int b) { return a < b ? -1 : (a > b); }
/* does appending w[k] (k = current last index) create an occurrence ending at k? */
static int creates(int k) {
    int c = w[k];
    for (int q = 0; q < np; q++) {
        int *p = pat[q];
        int r13 = cmp3(p[0], p[2]), r23 = cmp3(p[1], p[2]), r12 = cmp3(p[0], p[1]);
        for (int j = 1; j < k; j++) {
            if (cmp3(w[j], c) != r23) continue;
            for (int i = 0; i < j; i++)
                if (cmp3(w[i], c) == r13 && cmp3(w[i], w[j]) == r12) return 1;
        }
    }
    return 0;
}
static void dfs(int len, int wasc) {   /* len entries placed, wasc = weak ascents among them */
    cnt[len]++;
    if (len == N) return;
    for (int x = 0; x <= wasc + 1; x++) {
        w[len] = x;
        if (len >= 2 && creates(len)) continue;
        dfs(len + 1, wasc + (w[len - 1] <= x));
    }
}
static void run(void) { memset(cnt, 0, sizeof cnt); w[0] = 0; dfs(1, 0); }
static void setpat(int q, const char *s) { for (int t = 0; t < 3; t++) pat[q][t] = s[t] - '0'; }
int main(int argc, char **argv) {
    N = atoi(argv[1]);
    if (argc < 3) { np = 0; run(); for (int n = 1; n <= N; n++) printf("%lld ", cnt[n]); printf("\n"); return 0; }
    if (!strncmp(argv[2], "all", 3)) {          /* all k-subsets of the 13 patterns */
        int k = argv[2][3] - '0', idx[8];
        for (int t = 0; t < k; t++) idx[t] = t;
        while (1) {
            np = k; for (int t = 0; t < k; t++) setpat(t, PATS[idx[t]]);
            run();
            printf("{"); for (int t = 0; t < k; t++) printf("%s%s", t ? "," : "", PATS[idx[t]]); printf("}");
            for (int n = 1; n <= N; n++) printf(" %lld", cnt[n]);
            printf("\n"); fflush(stdout);
            int t = k - 1; while (t >= 0 && idx[t] == 13 - k + t) t--;
            if (t < 0) break;
            idx[t]++; for (int u = t + 1; u < k; u++) idx[u] = idx[u - 1] + 1;
        }
        return 0;
    }
    np = argc - 2; for (int q = 0; q < np; q++) setpat(q, argv[q + 2]);
    run();
    for (int n = 1; n <= N; n++) printf("%lld ", cnt[n]);
    printf("\n");
    return 0;
}
