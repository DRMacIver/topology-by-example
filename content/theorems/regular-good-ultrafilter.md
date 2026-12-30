---
name: Regular good ultrafilters at infinite regular cardinals
kind: general
concerns: {properties: [star-compact, countable-sets-closed]}
status: lean
lean: TopologyByExample.StarUltrafilters.regular_good
---
## Statement

Let $\kappa$ be an infinite regular cardinal. There are an ultrafilter
$p$ on $\kappa$ [good for $\kappa$](good-ultrafilter-countable-avoidance.md)
and finite sets $H(j)\subseteq\kappa$, for $j<\kappa$, such that
$$
\{j:i\in H(j)\}\in p\qquad(i<\kappa).
$$
The last condition says that $p$ is regular.

## Proof

We give the independent family argument. Write $P=[\kappa]^{<\omega}$.
Use $2^\kappa$ functions from $\kappa$ to $P$ such that prescribing values
at any finitely many distinct functions leaves $\kappa$ possible arguments.
To see that these exist, use triples
$(u,h,\alpha)$ with $u\in P$, $h:\mathcal P(u)\to P$ and $\alpha<\kappa$
as the arguments. There are $\kappa$ triples. The function indexed by
$A\subseteq\kappa$ returns $h(A\cap u)$. To accommodate finitely many
prescriptions choose $u$ separating the corresponding subsets, fill in
$h$, and vary $\alpha$.

Reserve one function $H$. Start a filter with the sets
$\{j:i\in H(j)\}$ and the complements of sets of size less than $\kappa$.
Maintain the condition that each finite prescription on unused functions
meets every filter member. This holds initially, since any finitely many
demands on $H$ can be met by a single value.

Consider all assignments $s\mapsto B_s\subseteq\kappa$ for $s\in P$ in
a list of length $2^\kappa$. At each stage only finitely many functions
are used up. Take unions of filters at limits. When treating an assignment,
try adjoining all $B_s$.

* If the condition would fail, a prescription on finitely many unused
  functions is disjoint from some intersection of a filter member with
  finitely many $B_s$. Adjoin the prescription instead and retire those
  functions. Independence is preserved and no extending ultrafilter
  contains every $B_s$.
* Otherwise adjoin all $B_s$, retire one unused function $f$ and adjoin
  the sets
  $$
  D_i=\{j:i\in f(j),\ j\in B_s\text{ for every }s\subseteq f(j)\}.
  $$
  To meet finitely many $D_i$ together with any prescription on the
  remaining functions, prescribe $f(j)$ to be the finite set of those
  indices and intersect with the finitely many required $B_s$. This
  verifies the condition. A point common to the $D_i$ for $i\in s$
  belongs to $B_s$ whenever $s$ is nonempty.

At each stage fewer than $2^\kappa$ functions have been retired, so
the construction continues. Any ultrafilter extending the final filter
has all the required refinements and still contains the demands on $H$. $\blacksquare$
