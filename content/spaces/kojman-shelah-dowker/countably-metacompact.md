---
value: false
status: lean
lean: TopologyByExample.KojmanShelah.not_countablyMetacompactSpace
references:
- {source: kojman-shelah-dowker, locator: "§3, Claims 8–16 and Theorem 3"}
---
## Proof

Intersect the [decreasing closed tails](../rudin-dowker-space/results/closed-tail-obstruction.md)
of $R$ with $X$. These closed sets
$$
 D_n=\{x\in X:x(k)=\omega_k\text{ for some }k\ge n\},\qquad n\ge 1,
$$
have empty intersection. We prove that every choice of open $U_n\supseteq D_n$
has nonempty intersection.

Let $r:Y\to X$ reset every coordinate off $S$ to $\omega_1$. This is
continuous since the preimage of a box containing such fixed values
only constrains the retained coordinates. By the
[closedness argument](results/closed.md), $Y$ is closed in $R$. Thus
$V_n=(R\setminus Y)\cup r^{-1}(U_n)$ is open in $R$. Take $m\in S$
with $m\ge n$. Then $V_n$ contains the entire stratum where the first
$m$ coordinates are at their endpoints and all subsequent ones are
strictly below theirs. Indeed, $r$ preserves coordinate $m$.

By the [descent through the strata](../rudin-dowker-space/results/closed-tail-obstruction.md),
$V_n$ contains a final strict cone in the stratum with just the first
coordinate at its endpoint. For $k>1$ let $a(k)$ be the supremum of the
countably many corresponding lower bounds at $k$. Each $a(k)<\omega_k$
by regularity. Choose a scale function of uniform cofinality $\aleph_1$
eventually exceeding $a$ on $S$. Use its values there, replacing the
finitely many exceptions and all omitted coordinates $k>1$ by
$a(k)+\omega_1<\omega_k$. Together with $\omega_1$ at coordinate one
this gives $y\in Y$ in every cone. Hence $r(y)\in\bigcap_n U_n$.
[Countable metacompactness](../../theorems/countably-metacompact-decreasing-closed-sets.md)
would give open enlargements with empty intersection, a contradiction. $\blacksquare$
