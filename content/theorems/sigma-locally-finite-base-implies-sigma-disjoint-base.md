---
name: Refining a σ-locally finite base into disjoint layers
kind: implication
hypotheses: [sigma-locally-finite-base]
conclusion: sigma-disjoint-base
status: lean
lean: TopologyByExample.SigmaLocallyFiniteBase.sigmaDisjoint
---
## Statement

Every space with a [σ-locally finite base](../properties/sigma-locally-finite-base.md)
has a [σ-disjoint base](../properties/sigma-disjoint-base.md).

## Proof

Write the given base as a union of locally finite families
$\mathcal B_a$, $a\in\mathbb N$. For each pair $t=(x,U)$ with
$x\in U$ and $U$ basic, choose a decreasing sequence of basic
neighbourhoods $U_i(t)$ of $x$, starting at $U_0(t)=U$.
Choose a layer $a_i(t)$ containing $U_i(t)$, then choose $U_{i+1}(t)$
small enough to meet only finitely many members of this layer.

Starting from $U_i(t)$, work backwards through the layers
$a_{i-1}(t),\ldots,a_0(t)$. At each step replace each current set
by all the members of the next layer that it meets, discarding the
set if there would be infinitely many replacements. Write $F_i(t)$
for the resulting finite family. Thus $F_0(t)=\{U\}$, and
$F_i(t)\subseteq F_{i+1}(t)$ since the first step from $U_{i+1}(t)$
includes $U_i(t)$.

Well-order the base. List each $F_i(t)$ in some order. The pattern
through depth $n$ records the layer numbers, list lengths and all
order comparisons between entries of the lists up to and including
$n$. There are countably many possible patterns. Say $s$ matches
$t$ to depth $n$ if their patterns agree and
$U_n(s)\cap U_n(t)\ne\varnothing$. Then for $i<n$,
$$
F_i(t)\subseteq F_{i+1}(s),\qquad F_i(s)\subseteq F_{i+1}(t).
$$
Indeed $U_{i+1}(s)$ meets $U_i(t)$, and the remaining steps use
the same layers. Interchanging the pairs gives the other inclusion.

Fix $t$. We claim that each entry $A$ of each list $F_i(t)$ agrees
with its counterpart for every $s$ matching $t$ to sufficiently
great depth. Argue by induction on $A$ in the well-order. Take the
depth greater than $i$ and large enough for the finitely many
entries smaller than $A$ on the list $F_{i+1}(t)$ to agree with
their counterparts. Write $B$ for the counterpart of $A$.

* If $B<A$, then $B$ occurs on the list $F_{i+1}(t)$. Its
  counterpart there is also $B$. This contradicts preservation
  of the strict comparison with $A$.
* If $B>A$, then $A$ occurs on the list $F_{i+1}(s)$. Its
  counterpart on $F_{i+1}(t)$ must be smaller than $A$, so
  the two entries must already agree. This too is impossible.

For each $t$ take a depth at which the claim holds for $U_0(t)$.
Group the chosen neighbourhoods first by depth and pattern, then
by their initial basic set. Within each depth and pattern take one
open union for each initial set. Two such unions can meet only if
their initial sets coincide, by the claim. The unions form a base
since the union obtained from $(x,U)$ contains $x$ and lies in
$U$. $\blacksquare$
