# The chain condition and the remaining trees

We finish the [mixed iteration](towers.md). The first part proves
the chain condition at each cut, as the last assertion in that
induction. The second uses it to prove Souslin's hypothesis. It is
important that we can bound the support of a single proposed tree
and its condition even though we cannot list all the trees in
$\omega_2$ steps.

## Aligning two models

Use countable elementary models $M^0,N^0$ of a sufficiently large
structure in $W$ and an isomorphism $h^0$ between them. Include the
system of names, fixed surjections from $\omega_1$ onto every nonzero
$i<\kappa$, and enumerations by $\omega_1$ of dense subsets of $P_i$
for $i<\kappa$. The small dense subsets exist by
[the support lemma](supports.md#the-orders). For each common fixed
cut $i<\kappa$, $h^0$ fixes all members of $M^0\cap i$ and maps
them onto $N^0\cap i$, by the surjection and the common $\omega_1$
height. Similarly the model portions of the chosen dense subset
of $P_i$ are fixed.

Consequently the generics at such a cut agree under the isomorphism.
Use ccc to decide every model condition's membership by a model
antichain in the fixed dense presentation. Write $M_i,N_i,h_i$
for the lifts in $W_i$. Alignment of the traces of another order
will mean that the two traces are generic over the respective
models and correspond by the indicated isomorphism.

### A single antichain step

Consider $R(T)$ in its [construction universe](promises.md) and
isomorphic countable models $M,N$ of common height $\delta$ with
isomorphism $h$. The isomorphism fixes every target tree common
to the models. In fact if $X$ is its code as a subset of $\omega_1$,
$X$ and $h(X)$ agree below $\delta$, and both belong to $N$.
If they differed, their first difference would belong to
$N\cap\omega_1$.

Starting with $r\in R(T)\cap M$, make the descending moves $r_n$
of the master construction in $M$ and use $h(r_n)$ in $N$. Interleave
the dense set and room tasks on both sides. When moving in either
model, carry the finite protections from the other side across
the isomorphism as paths through levels **below** $\delta$.
The transferred paths need not have nodes at $\delta$ there.
The avoidance lemma needs just the lower projections. Thus we can
respect both lists at each step. Take the two lower bounds by
union on each side. On common targets all marks agree, as all
their labels below $\delta$ are fixed. Include here the fixed
targets of promises even if unmarked. The union of the two lower
bounds is a condition, since the other side has added no different
marks on any target of a promise. This gives a common master below
$r,h(r)$ forcing aligned traces. The sequences determined the two
traces by the dense sets deciding membership.

### The assertion on an interval

For a common fixed $\beta<\kappa$ and a common cut $i\le\beta$
write $a_i$ for the Boolean event that the $H_i$ traces over
$M_\beta,N_\beta$ are aligned. Take the completions in $W_\beta$.
These events are the same as those made at $i$ over $M_i,N_i$.
For genericity this is [transfer through the ccc tail](towers.md#induction-and-model-conventions).
The intersections of both models with $H_i$ and the map on them
are unchanged. Equivalently commute the $H_i$ and tail generics,
using the fixed dense presentation of the ccc order for alignment.

For each $\eta\le\beta$ in both models and $p$ in the first model's
part of the Boolean completion of $H_\beta$ we claim
$$
 \tag{14}
 a_\eta\wedge\pi_\eta^\beta p
 \ \le\ \pi_\eta^\beta\big(a_\beta\wedge p\wedge h_\beta(p)\big).
$$
In particular at $\eta=0$ this gives compatibility for a condition
and its image. The case $\eta=\beta$ follows from alignment.

We use a dense presentation freely in proving (14). If the assertion
is known for actual conditions in that presentation, consider a
generic through the left hand side. The projections of actual
conditions below $p$ are predense below $\pi_\eta^\beta p$. A
dense set in the model refines these projections or is disjoint
from $\pi_\eta^\beta p$, so by genericity one of the actual
conditions from the model has projection in that generic. Its
image refines $h_\beta(p)$, proving the assertion by taking joins.
The same argument transfers the interval assertion at an earlier
terminal cut $j$ to $W_\beta$. Old conditions of $H_j$ in $M_\beta$
are in $M_j$ and their images agree. The earlier inequalities on
them persist by transfer of the trace events and of old Boolean
operations. Then pass to arbitrary Boolean values as just described.

Prove (14) by induction. At a successor $\beta=j+1$ work first
in $W_j$ with the two-step presentation of $H_\beta$. Use the
earlier assertion to align the traces at $j$ below the first
part of the condition and its image. In the corresponding extension
the lifts of the two models are isomorphic, by the aligned traces.
Apply the simultaneous master construction at $R(T_j)$ to the
last coordinate. This gives (14) by two-step composition and transfer
to $W_\beta$.

At countable cofinality choose increasing common cuts cofinal in
$\beta$ starting with $\eta$. Begin with the left hand side of
(14) and a pending thread $p$ in $M_\beta$. At a current cut $i$
maintain a Boolean piece $b\le a_i$ and a pending refinement $u$
of $p$ in $M_\beta$ with $b\le\pi_i^\beta u$. For the next dense
open set in $M_\beta$, below $b$ select a refinement $u'$ in its
model part with projection in the prefix generic. This uses the
predensity argument above. Its image supplies the corresponding
refinement on the other side. At the next cut $j$ apply the earlier
interval assertion to $\pi_j^\beta u'$ to obtain a piece below
$a_j$ and the projections of $u',h_\beta(u')$, projecting exactly
to the part of $b$ selecting $u'$. Indeed (14) there gives at least
that projection, and we can intersect with the image of the desired
piece. Continue with pending $u'$, mixing the alternatives over the
partition at $i$. Include dense tests deciding membership of each
model condition. The resulting thread lies, on each piece, below
the selected refinements and their images, since all later projections
do. Thus it enforces aligned traces and projects onto the left
hand side of (14).

At uncountable cofinality $\beta<\kappa$, put
$\gamma=\sup(M^0\cap\beta)=\sup(N^0\cap\beta)<\beta$. Use the
same construction up to $\gamma$, inside $W_\gamma$. The model
conditions are taken in the direct union. The pending condition
and each new refinement belong at a cut of the model below $\gamma$,
so take the next cut past it. The dense traces, and the matching
of the two lists, are available in $W_\gamma$. As in the boundedness
argument of [the tower proof](towers.md#one-model-uncountable-cofinality),
membership for each relevant pair of model names is decided by a
countable antichain in the model bounded below $\gamma$. The
predensity assertions for selecting the refinements hold in
$W_\beta$ by genericity on $a_i$, hence in $W_\gamma$ because
they compare joins of the already available Boolean values.

Here the next cut may depend on the selected refinement. At a node
of the construction partition the current piece into Boolean values
$d$ choosing a witness and a next cut. Give each child at its cut
a piece projecting exactly to $d$. Require the cut at step $n$ to
pass the $n$th term of a fixed cofinal sequence. For any intermediate
cut take the join of projections from the first nodes reaching or
passing it. These joins project exactly to one another. Each child
partition covers its parent by projection, and each intermediate
cut is reached after a bounded finite number of steps on every
path. On a piece $d$ the thread is below the selected child at
its cut, since other choices at this and preceding splits are
disjoint there. The thread in $H_\gamma$ therefore supplies the
required common condition in $H_\beta$. This proves (14).

## The $\aleph_2$-chain condition

At a proper cut $\beta<\kappa$ suppose a $P_\beta$ condition forces
an antichain in $H_\beta$ indexed by $\kappa$. In $W$ take countable
elementary models containing the individual names and the common
data, including the condition and $\beta$. By CH and the countable-set
$\Delta$-system lemma thin to isomorphic models fixing the common
root pointwise and matching the distinguished names. Indeed there
are only $\aleph_1$ isomorphism types of countable structures in
the indicated countable language, even with all root elements
named. In an extension through the condition the lifts agree
as above, so (14) at zero gives compatibility of two members.
This proves the chain condition at proper cuts. It persists to
later $W_j$ since $H_\beta*P_{\beta j}$ is $\kappa$-cc by the
two-step theorem, and the factors can be taken in either order.

### At the last cut

Now CH need not hold in $W_\kappa$. Work in $W$ with $P_\kappa$
names for a proposed antichain of length $\kappa$ in $H_\kappa$,
below a common condition. Use the direct union presentation. Choose
models $M^0_\xi$ containing the names, each with its index $\xi$,
and thin as above. After thinning, the parts of $M^0_\xi\cap\kappa$
outside the root are nonempty, above the common indices and
successively disjoint in order. This uses regularity of $\kappa$
and the countable root. Let $\delta_\xi$ be the first such outside
index. It has cofinality $\omega_1$. A successor would have a fixed
predecessor, and a countable cofinal sequence in the model would
consist entirely of fixed ordinals. In either case $\delta_\xi$
would itself be fixed between the models.

Inside each model strengthen the common $P_\kappa$ condition to
$q_\xi$ deciding a cut $j_\xi<\kappa$ through which the indicated
member $p_\xi$ is supported. Decide also a cut $i_\xi<\delta_\xi$
and a $P_{i_\xi}$-name for a condition $v_\xi$ of $H_{i_\xi}$
below $\pi_{\delta_\xi}^\kappa p_\xi$. This is possible by direct
union density at $\delta_\xi$ and by choosing an earlier name for
the old condition. The choices are in the model by elementarity.
Thus $i_\xi$ is in the root. Thin again to a fixed $i$ and names
for $v_\xi$ occupying the same position in the isomorphic models,
of which there are only countably many.

By ccc of $P_\kappa$ choose compatible $q_\xi,q_\zeta$ with
the first outside part earlier. In an extension through both, the
two $v$'s are images under the isomorphism of the lifts just to
$W_i$. No alignment of the whole $P_\kappa$ generics is needed.
The assertion at $i$ gives a common strengthening in $H_i$.
Combine it with $p_\xi$ using projection at $\delta_\xi$. This
combination still lives strictly before $\delta_\zeta$, since
$j_\xi<\delta_\zeta$. It refines $v_\zeta$ and is therefore
compatible with $p_\zeta$ by projection at $\delta_\zeta$.
This is the required contradiction. It finishes the simultaneous
induction with [the tower argument](towers.md).

## Bounded presentations of names

Work with the whole forcing
$$
 A_\kappa*P_\kappa*H_\kappa
$$
over the original model. At any cut the corresponding
$A_\kappa*P_i*H_i$ is a complete prefix forcing. Indeed commute
the fixed $H_i$ with $P_{i\kappa}$, and use the complete embedding
in $H_\kappa$. For $i<\kappa$ we can also stop just after $R(T_i)$
and before the next real coordinate. The order $H_i*R(T_i)$ is already
fixed in $W_i$ and preserves ccc of $T_i$, so the same commutation
applies. We will use a cut chosen **after** fixing both a
name for a proposed surviving tree and a condition forcing it.

Here is a precise support bound. A single condition of $R(T_i)$
has a code of hereditary size at most $\aleph_1$, with ordinal
labels. The trees are relations on $\omega_1$. Each promise is
a nice name for a subset of a fixed set of at most $\aleph_1$
tuples, and each membership and the activation region are given
by countably many $T_i$ patterns. Only $\aleph_1$ pattern coordinates
can occur in the code. Use the presentations themselves so that no
arbitrary well-order of names enters the choice of representatives.

At a successor use an earlier condition and a nice name over the
earlier $H$ for such a code, with defaults off that condition.
Use **all** these nice names in the construction universe, working
up to forcing equivalence. Tag pattern coordinates in the codes
separately from other ordinal labels. A relabelling of pattern
coordinates acts only on those fields and recursively on the
conditions in the names.
A code of hereditary size at most $\aleph_1$ can be given by a
well-founded relation on a subset of $\omega_1$ with ordinal labels.
A name for a bit or an ordinal uses at most $\aleph_1$ earlier
conditions by the chain condition. At a limit thread represent
each Boolean entry by an antichain below it with that join, again
of size at most $\aleph_1$ in the current model. A proper cut has
at most $\aleph_1$ indices, and at the last cut take the direct
union. Continue recursively into the earlier conditions in these
descriptions. Along each descent the indices strictly decrease,
so counting finite paths gives at most $\aleph_1$ pieces. At each
old cut the presentations can be chosen in its construction
universe, using the indicated dense presentations recursively.
A nice $H_\kappa$-name for a tree has the same bound.

Give the ordinal data of these codes in $W_\kappa$ nice names
over $A_\kappa*P_\kappa$ in the original model. Again this uses at
most $\aleph_1$ conditions by the chain condition. Use the dense
presentation in which a $P_\kappa$ condition is given by an
$A_j$-name at a decided proper cut $j$. This is possible since
the construction through $j$ is already defined over $A_j$.
The preparation condition itself has countable support. Include
all $H$ indices used and all slots explicitly labelled in the
codes, including all possible slot values on their deciding
antichains. All these bounds are simultaneously below some
$\alpha<\kappa$ by regularity, also including the condition
under consideration.

Consequently, after strengthening if necessary, the condition and
the tree have presentations in the prefix $A_\kappa*P_\alpha*H_\alpha$.
Decode in $W_\alpha$ with the full preparation present. Each
earlier $H$ order is fixed there and the indicated joins of its
conditions are unchanged on passing to the later real forcing.
All the $H$ conditions in the tree name are from the prefix.
This argument bounds the **syntax**. In particular the validity of
a promise can still depend on the whole prepared pattern order.

## Permuting the remaining coordinates

Suppose a condition $q$ of the total forcing claims a normal
splitting tree $S$ survives. Take $\alpha$ as just described for
$q$ and $S$. Permutations of the coordinates at or above $\alpha$
act on the prefix. Indeed they act on $A_\kappa$ by relabelling
the domains of the assignments. They preserve the earlier $P$
recipes, defined over the indicated initial preparations. They carry
every earlier $T_i$ to the correspondingly relabelled pattern
order. The definition of $R(T_i)$ is invariant under this transport.
It uses all the targets satisfying the product test, and names for
promises are carried to the corresponding names. In detail, for
preparation generics $G$ and $\tau G$ related by such a permutation
$\tau$, the universes coincide and the two interpretations of $T_i$
are isomorphic by $v\mapsto\tau v$. Apply this latter map to the
patterns in a promise code, leaving the tree and node labels fixed.
At a successor transport names by the earlier isomorphism and use
this map on the promise codes. At a limit transport Boolean values
by taking joins of the images of their presenting antichains. This
preserves the projections and hence takes threads to threads.
Induction on the codes in the support bound now fixes the presentations
of $q$ and the proposed name for $S$ in the prefix forcing, up to
forcing equivalence. We require no invariance of later real forcing.

Below $q$ the prefix must force $S\times T_\alpha$ nonccc. Indeed
$S$ must still be Souslin in the prefix, since its failure to be so
would persist. If some extension forced that product ccc then
$R(T_\alpha)$ in the next step would add an unbounded antichain
of $S$, a contradiction.

A witness to failure of the chain condition for the product uses
at most $\aleph_1$ pattern coordinates. The prefix forcing is
$\kappa$-cc, so below a strengthening these coordinates can be
covered by a ground set of size at most $\aleph_1$, taking possible
values on antichains for a name for their enumeration. Move this
set by a ground permutation fixing all coordinates below $\alpha$
into the set $D$ of remaining discrete coordinates, which has size
$\kappa$. The transported condition is still below $q$ and forces
$S\times T_D$ nonccc. It need not be compatible with the untransported
strengthening.

In that prefix extension $T_D$ is ccc by preservation of $T_\alpha$.
So some $T_D$ condition forces that $S$ fails ccc. But restriction
to these discrete choices is a projection from the remaining
$P$ quotient onto $T_D$. Any extension of the discrete pattern
can be combined with the old condition, since it agrees wherever
already specified and there are no other requirements on those
letters. This lifting property on the old orders still holds after
$H_\alpha$. Commuting factors as above, we can thus extend the
transported condition in the total forcing so that $S$ has an
uncountable antichain. It persists to the final model, contradicting
$q$. This proves Souslin's hypothesis.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
