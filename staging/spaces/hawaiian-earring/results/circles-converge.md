---
name: The circles converge to the origin
status: lean
lean: TopologyByExample.Earring.eventually_circle_subset
order: 1
---
## Statement

Every neighbourhood $U$ of the origin $o$ in the plane contains all but finitely many of the circles
$C_n$: there is $N$ such that $C_n \subseteq U$ for every $n \ge N$.

## Proof

Choose $\varepsilon > 0$ such that $U$ contains every point $(x, y)$ with $|x| < \varepsilon$ and
$|y| < \varepsilon$, and choose $N$ with $1/(N + 1) < \varepsilon / 2$. Let $n \ge N$, so that
$r_n \le 1/(N + 1) < \varepsilon / 2$, and let $(x, y) \in C_n$. Then
$0 \le x \le 2 r_n < \varepsilon$, and $y^2 = r_n^2 - (x - r_n)^2 \le r_n^2 < \varepsilon^2$, so
$|y| < \varepsilon$. Hence $(x, y) \in U$. $\blacksquare$
