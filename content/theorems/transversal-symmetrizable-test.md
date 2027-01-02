---
name: 'Testing the five $\alpha$-properties and both transversal dichotomies on symmetrizable spaces'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, full-transversal-dichotomy, partial-transversal-dichotomy, symmetrizable, t1, frechet-urysohn, sigma-compact, countable-network, sober, well-filtered, dense-isolated-points, has-countable-dispersion-set, cardinality-c, compact, coherent, unique-sequential-limits, t2, totally-path-disconnected]
status: lean
lean: TopologyByExample.Alpha.Transversal.symmetric_model
---
## Statement

Let $\mathcal C$ be the [class specified by the properties of the
line of common limits](transversal-line-of-limits.md). In particular,
its members are noncompact [symmetrizable](../properties/symmetrizable.md)
[Fréchet–Urysohn](../properties/frechet-urysohn.md) spaces with a
[countable network](../properties/countable-network.md).

For every space $X$ there is a single $Y\in\mathcal C$ agreeing
with $X$ on each of [$\alpha_1$](../properties/alpha-1.md),
[$\alpha_{1.5}$](../properties/alpha-1-5.md),
[$\alpha_2$](../properties/alpha-2.md),
[$\alpha_3$](../properties/alpha-3.md),
[$\alpha_4$](../properties/alpha-4.md) and the
[full](../properties/full-transversal-dichotomy.md) and
[partial](../properties/partial-transversal-dichotomy.md)
transversal dichotomies.

## Proof

*Reducing to one nonisolated point.* Take the
[countably infinite Hausdorff almost discrete Fréchet–Urysohn
space](transversal-countable-model.md) $D$ agreeing with $X$ on
the seven properties. The construction applies also to empty $X$.
Let $a$ be the unique nonisolated point of $D$. Since no infinite
set converges to an isolated point, each of the seven properties of
$D$ is equivalent to its local condition at $a$.

The point $a$ lies in the closure of $D\setminus\{a\}$. Take a
sequence in this complement converging to $a$. Its range is infinite
since finite sets in $D$ are closed, and each neighbourhood of $a$
misses only finitely many points of the range. Consequently the
[line of common limits](transversal-line-of-limits.md) $Y=L_a$
belongs to $\mathcal C$.

*Reading the conditions on a line of common limits.* For any point
$b$ of any space $B$, the [five $\alpha$-properties of $L_b$](alpha-line-of-limits.md)
are exactly the local ones at $b$ in $B$. We prove the corresponding
equivalences for the two dichotomies.

Fix $r\in\mathbb R$. A subset of the isolated copy of $B$ in
$L_b=B\sqcup\mathbb R$ converges to $r$ exactly when it converges
to $b$ in the original topology of $B$. In one direction this
follows from the definition of the open sets of $L_b$. In the
other, test with the whole line together with any neighbourhood
of $b$ in $B$. A subset of the real copy converges to $r$ exactly
when it does so in the usual topology.

At $r$ in the real line, [first countability gives $\alpha_1$](first-countable-implies-alpha-1.md).
Thus one converging set can contain almost all of every row, giving
the first alternative of both dichotomies. Apply the results on
covering injections for the [full](transversal-full-covering-injections.md)
and [partial](transversal-partial-covering-injections.md) dichotomies
to the two inclusions. Each dichotomy at $r$ in $L_b$ is equivalent
to the corresponding condition at $b$ in $B$. The points outside
the line are isolated, so the same holds for the global dichotomies
on $L_b$.

Taking $B=D$ and $b=a$ gives all seven equivalences for $Y=L_a$.
$\blacksquare$

In particular, an assertion depending only on which of the seven
properties hold is valid for all spaces exactly when it is valid
throughout $\mathcal C$.

*From all spaces to $\mathcal C$.* Restrict the assertion to
members of the class.

*From $\mathcal C$ to all spaces.* Given any $X$, apply the
assertion to the space $Y$ constructed above. The seven truth
values are the same on $X$ and $Y$, so the assertion holds for $X$.
$\blacksquare$
