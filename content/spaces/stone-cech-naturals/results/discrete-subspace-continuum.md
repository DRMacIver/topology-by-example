---
name: A discrete subspace of cardinality $\mathfrak{c}$
status: lean
lean: TopologyByExample.StoneCechNaturals.exists_discreteTopology_continuum_le_mk
order: 3
---
## Statement

There is a set $S \subseteq \beta\mathbb{N}$ that is discrete as a subspace and
has $|S| \ge \mathfrak{c}$.

## Proof

Let $\Sigma$ be the set of finite sequences of $0$s and $1$s. It is countable, so
we may fix an injection $e : \Sigma \to \mathbb{N}$. For
$f : \mathbb{N} \to \{0, 1\}$ and $n \in \mathbb{N}$ let $f|n \in \Sigma$ be the
sequence $(f(0), \dots, f(n-1))$ of length $n$, and let
$$c_f(n) = e(f|n), \qquad B_f = \{c_f(n) : n \in \mathbb{N}\}.$$
The map $c_f$ is injective, since the sequences $f|n$ have different lengths.

*Claim 1: if $f \ne g$, then $B_f \cap B_g$ is finite.* Choose $k$ with
$f(k) \ne g(k)$. If $c_f(m) = c_g(n)$, then $f|m = g|n$, so $m = n$ and $f$ and
$g$ agree below $n$, so $n \le k$. Hence $B_f \cap B_g$ lies in
$\{c_f(n) : n \le k\}$.

*Ultrafilters on the sets $B_f$.* The subsets of $\mathbb{N}$ with finite
complement form a family that does not contain $\emptyset$ and contains the
supersets and pairwise intersections of its members. By Zorn's lemma it is
contained in a maximal such family $v$, which is an ultrafilter. No finite set belongs to $v$, since its complement
does. For each $f$ let
$$u_f = \{A \subseteq \mathbb{N} : c_f^{-1}(A) \in v\}.$$
This is an ultrafilter, as preimages respect inclusions, intersections and
complements. It contains $B_f$, since $c_f^{-1}(B_f) = \mathbb{N}$, and it
contains no finite set $A$, since $c_f^{-1}(A)$ is then finite, $c_f$ being
injective.

*Claim 2: $B_f \in u_g$ if and only if $f = g$.* If $f \ne g$ and $B_f \in u_g$,
then $B_f \cap B_g \in u_g$, and this set is finite by Claim 1, which is
impossible. The converse was shown above.

Let $S = \{u_f : f : \mathbb{N} \to \{0, 1\}\}$. By Claim 2 the map
$f \mapsto u_f$ is injective, so $|S| = 2^{\aleph_0} = \mathfrak{c}$. By Claim 2
again, the basic open set $\widehat{B_f}$ meets $S$ exactly in $\{u_f\}$, so
every point of $S$ is isolated in $S$, and $S$ is discrete. $\blacksquare$
