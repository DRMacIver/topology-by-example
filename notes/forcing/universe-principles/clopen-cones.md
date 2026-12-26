# Hereditary paracompactness and small nonmeagre sets

Here $Hp$ says that every completely normal Corson compactum is hereditarily
paracompact. The implications from $M,O$, from $Hu,O$ and from $\neg D,O$
to $Hp$ have **one common countermodel in Lean**. There is also a
**ZFC implication in Lean**,

$$
  Hp\land\neg M\ \Longrightarrow\ E.
$$

Equivalently, given an uncountable $Q$-set, $Hp$ entails
$\operatorname{non}(\mathcal M)>\aleph_1$. There is no hypothesis about
Souslin trees in this implication.

## 1. The three counterexamples together

Use the first model of [Perfect normality 16, §4](perfect-normality-16.md),
with the clarifications of its [review](perfect-normality-check-22.md).
The iteration forces Souslin's hypothesis and Martin's axiom for
$\aleph_1$ dense sets in $\sigma$-centred orders. The latter gives
$\mathfrak t>\aleph_1$. The model therefore has $O,C$, hence also
$\neg D,Hu,M,\neg E$. In particular $\mathfrak b>\aleph_1$ and there
is an uncountable $Q$-set.

The important additional fact about the space witnessing $\neg L$ is
that it is **zero-dimensional**. In [part 9, §§2–3](perfect-normality-9.md)
the successive spaces sit in Boolean cubes, with a point at a successor
stage obtained by appending a zero or a one. This is still a closed
subspace of the cube when the space is read in the extension. Part 16,
§1.2 preserves hereditary Lindelöfness, and §4 takes a closed nonseparable
subspace. The clopen cylinders still give a base on this subspace.

The following argument is [proved in Lean](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/ClopenCones.lean).
In a nonseparable zero-dimensional perfectly normal compact Hausdorff
space choose $x_\alpha$ for $\alpha<\omega_1$ successively outside the
closure of the earlier points. Pick a clopen $U_\alpha$ containing
$x_\alpha$ and missing that closure. Restrict to the closure of the
sequence. By first countability each point there lies in the closure of a
countable initial segment, so belongs to only countably many $U_\alpha$.
Map to $2^{\omega_1}$ by their characteristic functions. The image is
compact and hereditarily Lindelöf. The positive coordinate sets separate
points and are nonempty and distinct, as witnessed by the images of the
$x_\alpha$. Thus we have Lindelöf cones ($LC$).

Since $\mathfrak b>\aleph_1$, the cones have finite selections. With the
$Q$-set this gives a completely normal Corson compactum which fails to be
hereditarily paracompact, by the [cone construction](../../../lean/TopologyByExample/OpenProblems/Resolved/LindelofCones/Basic.lean).
This is a second space, constructed using the first. Consequently the same
universe satisfies
$$
 M\land Hu\land\neg D\land C\land O\land\neg Hp.
$$

The same argument gives $LC$ and $\neg Hp$ in both models of part 16,
§5, using $Hu,\neg E$ directly. The Canjar variant in
[part 18, §1](perfect-normality-18.md) also keeps this space, giving $LC$.
It has $\mathfrak b=\aleph_1$, so that last application of finite selections
does not follow there.

The [three iterations in Lean](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Nodes.lean)
give the covered nodes principle in the final models. During the proof of
[thinning](../../../lean/TopologyByExample/Forcing/PnRows/Thin.lean) the
auxiliary extensions preserve the ground relations that catch whole columns
on unbounded sets. The countable traces of the block order suffice for this.
In the final models the finite covering property for basic open sets gives a nonseparable perfectly
normal closed subspace of the Boolean cube, so the clopen argument applies.
The [Canjar variant](../../../lean/TopologyByExample/Forcing/UniverseSpectrum/Joint/Canjar.lean)
first adds the Cohen reals and then adds the generic nodes. Countable
compatibility traces for the finite-tree forcing preserve the labelled
unbounded family. The same argument handles the stages destroying Souslin
trees. The [joint theorems](../universe-theorems.yaml) record all four
applications.

## 2. Simultaneous approximation gives finite selections

Recall what finite selections require. Given countably many sets $D_n$
of cone indices, we want finite $B_n\subseteq D_n$ such that for each
$a$, for all sufficiently large $n$ with $a\in D_n$,
$$
  C_a\subseteq\bigcup_{i\in B_n}C_i.
$$
The cutoff may depend on $a$. We prove this for a particular family of
cones when $\operatorname{non}(\mathcal M)=\aleph_1$, where simply
bounding $\aleph_1$ functions by a common eventual bound is unavailable.

**One list for countably many targets.** Fix positive summable errors
$r_j$. At each countable initial segment of the cube enumerate its
clopens as $c_i$, and fix a nonmeagre family
$\{g_\xi:\xi<\omega_1\}\subseteq\omega^\omega$. Put
$A_{\xi j}=c_{g_\xi(j)}$. For any probability measure and any sequence of
closed sets $F_n$ on that segment, choose $i(n,j)$ so that $c_{i(n,j)}$
contains $F_n$ and its excess has measure less than $r_j$. For each $n$
the functions agreeing with $i(n,\cdot)$ infinitely often form a comeagre
set. Their countable intersection meets the family. Thus **one** $\xi$
works for every $n$, though the good indices $j$ can be different.

**The quantitative estimate.** Use the [tower of closed sets](../../../lean/TopologyByExample/Theorems/LindelofCones/ListTower.lean)
$K_a$ and its probability measure $\mu$. Membership in $K_a$ depends
only on coordinates below $a$. At coordinate $a$ the bit is forced to
zero off $K_a$ and is a fair toss on $K_a$. The compact space consists
of points with bit $a$ equal to one only on $K_a$, and $C_a$ is the
clopen set with that bit one. For any list on coordinates below $b$,
the tower construction gives, whenever $a\geq b,\xi$, for all sufficiently
large $j$,
$$
   K_a\cap A_{\xi j}\ne\varnothing
   \quad\Longrightarrow\quad
   \mu(K_a\cap A_{\xi j})\geq r_j.
$$
The cutoff here depends on $a,b,\xi$. The construction already enforces
this lower bound while making the space hereditarily Lindelöf. We retain
it for the selections.

For each $n$ take a good $j(n)\geq n$ for $F_n$, and set
$E_n=A_{\xi,j(n)}$. For every $a\geq\max(b,\xi)$ and all sufficiently
large $n$,
$$
  \mu(K_a\cap F_n)=0\quad\Longrightarrow\quad K_a\cap E_n=\varnothing.
$$
Indeed a nonempty intersection would have measure at least $r_{j(n)}$,
but the part outside $F_n$ has measure strictly less. Choosing a separate
list index for each $n$ would lose the common cutoff in the estimate.

**Applying the estimate.** By hereditary Lindelöfness represent each
union of the cones in $D_n$ by a countable subunion. Empty families need
no choices. All the chosen coordinates lie below a single countable $b$.
In the whole cube write $O_n$ for the corresponding union of positive
coordinate cylinders and $F_n$ for its complement. If $a\geq b$ and
$a\in D_n$, then $\mu(K_a\cap F_n)=0$. Otherwise the fair toss at $a$
would give positive measure to points in $C_a$ outside $O_n$.

Now $E_n^c$ is a compact subset of $O_n$, so finitely many of the chosen
cylinders cover it. The estimate gives the required eventual coverage of
each $C_a$ for $a\geq\max(b,\xi)$. Enumerate the remaining countably many
indices and at step $n$ include the first $n$ of them that are in $D_n$.
This proves [finite selections](../../../lean/TopologyByExample/OpenProblems/Resolved/LindelofCones/Simultaneous.lean),
or $\neg M\Rightarrow LP$. With an uncountable $Q$-set, the same cone
construction as in §1 now refutes $Hp$.

## 3. Consequences for the count

The [Lean rule](../../../lean/TopologyByExample/OpenProblems/Resolved/UniverseProperties/MeagreConesRule.lean)
eliminates all 336 formerly allowed assignments containing $\neg M,\neg E,Hp$.
Since $E\Rightarrow J$, this includes the 192 with $\neg M,\neg J,Hp$.
All three pairs in each exclusion have Lean witnesses. The total falls
from 55,552 to 55,216. Of the 101 assignments to the thirteen exact
properties, four more now force $\neg Hp$. They are precisely the ones
with $O,\neg M,\neg E$, since $\neg O,\neg E$ already implied $\neg Hp$.
The countermodel in §1 answers the three larger questions without
excluding any assignments.

One remaining distinction matters for further reductions. The argument
of §1 needs a **clopen** separating neighbourhood at each step. A general
failure of $L$ supplies a perfectly normal compactum, with no such
assumption. The 4,760 assignments with $\neg L,Hu,\neg E,Hp$ would require
every zero-dimensional perfectly normal compactum to be separable while
some perfectly normal compactum is nonseparable. The proof here does not
exclude that case.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
