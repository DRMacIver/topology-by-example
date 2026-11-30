---
name: A coherent sequence of finite-to-one functions
status: lean
lean: TopologyByExample.OmegaOne.coherentSeq_spec
order: 10
---
## Statement

For every countable ordinal $a > 0$ fix an enumeration $c^a_0, c^a_1, c^a_2, \dots$,
possibly with repetitions, of the ordinals below $a$. Define functions
$e_a : \omega_1 \to \mathbb{N}$, $a < \omega_1$, by recursion on $a$: $e_a(\gamma) = 0$
for $\gamma \ge a$, and for $\gamma < a$, if $j$ is the least index with
$\gamma \le c^a_j$, then
$$e_a(\gamma) = \max\big(j, e_{c^a_j}(\gamma)\big).$$
(If $\gamma = c^a_j$ this is $j$.) Then for every countable ordinal $a$:

1. for every $n \in \mathbb{N}$, only finitely many $\gamma < a$ have $e_a(\gamma) \le n$;
2. for every $\mu < a$, only finitely many $\gamma < \mu$ have $e_a(\gamma) \ne e_\mu(\gamma)$.

## Proof

By induction on $a$; both parts are empty for $a = 0$. Let $a > 0$, write $c_j = c^a_j$,
and for $\gamma < a$ let $j(\gamma)$ be the least $j$ with $\gamma \le c_j$, which exists
since $\gamma$ is some $c_j$. Every $c_j$ is below $a$, so both parts hold for each $c_j$
by induction.

*Part 1.* If $\gamma < a$ and $e_a(\gamma) \le n$, then $j = j(\gamma) \le n$, and either
$\gamma = c_j$ or $\gamma < c_j$ with $e_{c_j}(\gamma) \le n$. For each of the finitely
many $j \le n$ there are finitely many such $\gamma$, by part 1 for $c_j$.

*Part 2.* Let $\mu < a$, say $\mu = c_J$. For $\gamma < \mu$ we have $\gamma \le c_J$, so
$j = j(\gamma) \le J$. Suppose $e_a(\gamma) \ne e_\mu(\gamma)$. Then one of the following
holds: $\gamma = c_j$; or $\gamma < c_j$ and $e_{c_j}(\gamma) < j$; or $\gamma < c_j$ and
$e_a(\gamma) = e_{c_j}(\gamma)$, so that $e_{c_j}(\gamma) \ne e_\mu(\gamma)$. For each
$j \le J$ the first case gives one $\gamma$, the second finitely many by part 1 for $c_j$,
and the third finitely many: if $c_j < \mu$, by part 2 for $\mu$ (which is below $a$)
applied to $c_j$; if $c_j > \mu$, by part 2 for $c_j$ applied to $\mu$; and none if
$c_j = \mu$. So there are finitely many $\gamma$ in all. $\blacksquare$
