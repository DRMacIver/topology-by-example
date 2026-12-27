---
name: 'Joining compact blocks at eligible stages'
kind: general
status: lean
lean: TopologyByExample.OrdinalPatches.Construction.patches
---
## Statement

Suppose a [table of labels](../families/ordinal-patches/index.md)
matches the sets $D_\alpha$ as in the
[matching lemma](ordinal-patch-rows.md).
There is a system of coherent compact ordinal patches $K_\alpha$
with the following properties.

* For each $\alpha$ and each $i$ some relative neighbourhood of
  $\alpha$ in $K_\alpha$ is independent at $i$.
* If an ordinary open $O$ contains $\alpha$ and $f_i(\alpha)$,
  then $f_i$ maps some relative neighbourhood of $\alpha$ in
  $K_\alpha$ into $O$.
* At every eligible $\alpha$, the intersection $K_\alpha\cap D_\alpha$
  contains a ladder tending to $\alpha$ from below.

## Proof

Construct the patches in increasing order. At an ineligible
$\alpha$ take $K_\alpha=\{\alpha\}$. At an eligible $\alpha$
choose a matching ladder $(s_j)$ and limits $t_i$.

*Choosing the blocks.* For each $i$ fix a countable base
$(O_{in})_n$ of ordinary open neighbourhoods of the pair
$\{\alpha,t_i\}$. Take unions of corresponding members of
decreasing [local bases](../spaces/omega-one/first-countable.md)
at the two points. Put $G_0=\Omega$ and
$G_j=(s_{j-1},\omega_1)$ for $j>0$.

For each $j$ choose a clopen relative neighbourhood $B_j$
of $s_j$ in $K_{s_j}$, contained in $G_j$.
Impose the following requirements for $i\le j$.

1. The block $B_j$ is independent at $i$.
2. For every $n\le j$, if $O_{in}$ contains $s_j$ and $f_i(s_j)$,
   then $f_i[B_j]\subseteq O_{in}$.
3. Use the extra open test
   $$
   H_{ij}=
   \begin{cases}
   G_j & t_i=\alpha,\\
   G_j\cup[0,t_i] & t_i<\alpha.
   \end{cases}
   $$
   If $f_i(s_j)\in H_{ij}$ require $f_i[B_j]\subseteq H_{ij}$.

The independence requirements come from the first inductive
property at $s_j$. For the others use the second property
there, since each applicable test contains both $s_j$ and $f_i(s_j)$.
The [initial segments are open](../spaces/omega-one/results/closed-initial-segments-open.md).
Thus there are only finitely many neighbourhood restrictions,
and ordinal clopen intervals allow a clopen relative neighbourhood
inside their intersection.

*Joining the blocks.* Put
$$
K_\alpha=\{\alpha\}\cup\bigcup_j B_j.
$$
In $[0,s_j]$ this is a finite union of compact blocks.
Every point below $\alpha$ lies in one of these open initial
segments. Thus $K_\alpha$ is closed in $[0,\alpha]$ and compact.
At $x\in B_j$ the open set $G_j\cap[0,s_j]$ cuts out precisely
this block. Relative neighbourhoods at $x$ therefore agree with
those in $K_{s_j}$ and hence in $K_x$ by coherence below $\alpha$.
The patch contains the chosen ladder. The apex together with
all sufficiently late blocks is a relative neighbourhood of $\alpha$.

*The open-set condition.* Fix $i$ and an ordinary open $O$
containing $\alpha$ and $f_i(\alpha)$. Then $t_i\in O$ since
either $t_i=\alpha$ or $t_i=f_i(\alpha)$.
Choose $O_{in}\subseteq O$. Eventually $s_j$ and $f_i(s_j)$
both lie in $O_{in}$, and $j\ge i,n$.
Requirement 2 now gives $f_i[B_j]\subseteq O$ on all late blocks.

*Independence near the apex.* For fixed $i$, requirement 3
applies eventually. When $t_i=\alpha$ this follows from
the spacing of the matching ladder. When $t_i<\alpha$
it follows from convergence into the open set $[0,t_i]$.
Keep the apex and a tail of blocks with all three requirements
in force. Keep these blocks strictly above $t_i$ if $t_i<\alpha$
and strictly above $f_i(\alpha)$ if $f_i(\alpha)<\alpha$.

The apex cannot map into a retained block. Points of a block
cannot map to the apex or a later block since $f_i(y)\le y$.
The test $H_{ij}$ prevents them mapping to an earlier retained
block. Requirement 1 excludes distinct linked points in one
block, proving independence. $\blacksquare$
