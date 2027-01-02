# A thin upper subspace of He’s dcpo

**Theorem.** Assume $2^{\aleph_0}=\aleph_1$. There is a locally compact Scott dcpo $X$ satisfying
all of the following.

* Every principal upper set is countable.
* In Gruenhage’s point game the neighbourhood player can force convergence at every point. In
  particular $X$ is Fréchet–Urysohn and sequential.
* A sequence converges to every point. No point is greatest. Thus the whole space is irreducible
  closed with no generic point.
* Some decreasing sequence of dense open sets has empty intersection.
* No principal upper set is a $G_\delta$. Even in each principal ideal there is a point whose
  relative upper cone is not a relative $G_\delta$.

The trick is to keep *one countable block at each rank* in the
[rational-height version](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/content/spaces/he-dcpo/index.md)
of Zhengmao He’s construction. Merely dropping the large blocks has two risks. A Scott open in the
suborder might have no ambient open inducing it, and the parameter points needed for compactness
might disappear. We first arrange enough copies of the desired parameters. Then a diagonal argument,
using the countability of every upper cone, replaces the large directed system in
[the original local compactness proof](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/content/spaces/he-dcpo/locally-compact.md)
by an ordinary increasing sequence.

## 1. Ingredients taken from the ambient construction

Write $H$ for the repository’s dcpo. Heights $h(x)\in\mathbb Q$ are monotone and ranks
$\rho(x)<\kappa$ are antitone. Neighbourhoods have a basis of
$$
 W(t,F)=\{x:h(x)>t,\ \uparrow x\cap F=\varnothing\}
$$
for $t\in\mathbb Q$ and finite $F\subset H$. All cones until the last section of the proof are
computed in $H$.

Here are the facts about the marker construction that we use. They are proved in
[HeOrder](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Spaces/HeOrder.lean)
and
[HeCompact](https://github.com/DRMacIver/topology-by-example/blob/f4bc7004a73b4a7dda8bbe3db968698a3c24354c/lean/TopologyByExample/Spaces/HeCompact.lean).

1. The uncountable cardinal $\kappa$ is the additivity of an ideal on a product of countably many
   finite alphabets. Singletons belong to that ideal. Hence $\kappa\le\mathfrak c$. Countable sets
   of ranks are strictly bounded.
2. At coordinate $i=(q,j,k)$ only the points of height $q$ contribute. The markers of a given rank
   use at most $B(\epsilon,w_i)$ letters there, where $B(c,w)=2^{\lfloor cw\rfloor}$. There are only
   finitely many coordinates of any bounded weight. The cone of $x$ fits in an array of masks of
   sizes at most $B(u(h(x)),w_i)$. The construction arranges $p(t)<u(t)$, $u(r)<p(t)$ for $t<r$, and
   room for at least four individual rank markers in a mask of exponent $p(t)$.
3. A parameter $(g,E)$ at height $s$ consists of masks of exponent $p(s)$ and an upper set $E$
   strictly above height $s$ fitting those masks. The ranks covered by $g$ are bounded. At any rank
   strictly above the ranks of $E$ we can insert a point $x$ of height $s$ with
   $\uparrow x=\{x\}\cup E$. Call it a label for $E$. For $h(y)>s$ there is a parameter with
   $E=\uparrow y$. Coordinatewise ultrafilter limits of parameters are parameters. In particular
   membership in their upper sets is computed by the ultrafilter.
4. An increasing block $c_0,c_1,\ldots$ may be inserted at a fresh rank $a$ with monotone heights
   $t_n$ and external upper sets $A_n$ of earlier points. The $A_n$ must be upper, decreasing, and
   have heights at least $t_n$. The entire cone at $c_n$, including the later members of the block
   and $c_n$ itself, must fit the budget $u(t_n)$. For the blocks used here
   $\bigcap_n A_n=\uparrow z$ and $t_n\to h(z)$. Bounded subsets of the block have a greatest
   element when nonempty, and every unbounded subset has supremum $z$ with the required height.
   These checks give an admissible block.

The use of CH comes in the next step only.

## 2. Bookkeeping

Under CH, $\kappa=\omega_1$ as an initial ordinal, and there are only $\aleph_1$ countable requests.
A request describes either one label or one increasing block. A point is addressed by a rank and a
natural number within that rank. The data for a request are sequences of rational heights and
countable lists of addresses for each external set. The estimate is
$(\aleph_1)^{\aleph_0}=\aleph_1$. Schedule each request cofinally often by indexing requests
together with arbitrary lower bounds on the stage.

At stage $a$ insert just the requested block when it is available, using only earlier external
points. For an unavailable request a maximal point will do. Keep all the points of the chosen block.
One can use a constant enumeration for a singleton. Let $X\subset H$ be the union. Then

* $X$ is upper. All successors of a chosen point are in the same chosen block or among earlier chosen points.
* Every bounded range of ranks in $X$ is countable. In particular every cone in $X$ is countable.
* Every parameter with $E\subseteq X$ gets labels at arbitrarily high ranks, since its rank bound
  makes $E$ countable. In particular there are arbitrarily late maximal points at every height.
* Every prescribed countable block with countable external upper sets in $X$ that is admissible at
  every sufficiently late rank appears.

This last clause uses countability twice. One can name the data by countably many addresses, and
there is a stage past all their ranks. At sufficiently late repetitions every reference denotes the
intended point.

Since $X$ is upper, a nonempty directed subset has its ambient supremum in $X$, and the order and
its suprema are unchanged. Ambient Scott opens restrict to Scott opens.

## 3. Recovering the Scott topology

We will prove the stronger assertion that any upper subset $U$ of $X$ inaccessible by suprema of
increasing sequences in $X$ is relatively open. Fix $z\in U$.

**First approach from below.** There is $s<h(z)$ such that every $x\in X$ of height $s$ with all
strict successors above $z$ belongs to $U$. Otherwise take $s_n$ strictly increasing to $h(z)$ and
such counterexamples $y_n\notin U$ of heights $s_n$. Insert a block of heights $s_n$ with external
sets
$$
 A_n=\uparrow z\ \cup\ \bigcup_{j\ge n}\uparrow y_j
     =\uparrow z\ \cup\ \{y_j:j\ge n\}.
$$
Their intersection is $\uparrow z$. At any of the heights $s_j$ only two rank markers are needed,
and at all remaining heights the mask of $z$ suffices. The block has supremum $z$ and $c_n\le y_n$.
This contradicts the defining property of $U$.

**Pass to a limit label.** If no $F$ works in $W(s,F)$, choose
$$
 y_F\in (X\cap W(s,F))\setminus U
$$
for each finite $F\subseteq H\setminus\uparrow z$. Choose a parameter $v_F=(g_F,\uparrow y_F)$ at
$s$. Take the limit $(g,E)$ along an ultrafilter extending the tails in the inclusion order on these
finite sets. Every point outside $\uparrow z$ is eventually excluded, so
$E\subseteq\uparrow z\subseteq X$. Take a selected label $x$ for $(g,E)$. The first step gives
$x\in U$.

**The diagonal step.** If $C_i$ are nonempty countable sets along an ultrafilter $\mathcal F$, let
$C=\{w:\{i:w\in C_i\}\in\mathcal F\}$. Given one $\mathcal F$-large condition $T_n$ at each $n$,
choose $i_n\in T_n$ with
$$
 \limsup_n C_{i_n}\subseteq C.
$$
Indeed, enumerate each selected set as soon as it is chosen. At stage $n$, additionally avoid each
point outside $C$ in the first $n$ entries of the enumerations made at the previous stages. There
are only finitely many requirements and each is large. A point that ever occurs gets listed and, if
outside $C$, is then avoided eventually. No enumeration of the universe of possible points is
required.

Apply this with $C_F=\uparrow y_F$. For coordinate $i$ let
$$
 \ell_i=B(u(s)-p(s),w_i)-1.
$$
Require $g_{F_n}(i)=g(i)$ for all $i$ with $\ell_i\le n$. Only finitely many equalities are
required, and each is large. Put $y_n=y_{F_n}$. Each $w\notin\uparrow x$ is eventually absent from
$\uparrow y_n$.

**The second block.** Take constant height $s$ and
$$
 A_n=\uparrow x\ \cup\ \bigcup_{j\ge n}\uparrow y_j .
$$
The intersection is exactly $\uparrow x$ by the diagonal step. Each $A_n$ is countable. At height
$s$ only the marker of the fresh rank and that of $x$ occur. At a coordinate of a different height
we need the common mask $g(i)$ and at most $\ell_i$ exceptional masks, which fit since
$$
 (\ell_i+1)B(p(s),w_i)\le B(u(s),w_i).
$$
This block has supremum $x$, so some $c_n\in U$ forces $y_n\in U$, a contradiction.

We have proved $z\in W(s,F)$ and $X\cap W(s,F)\subseteq U$ for some finite $F$. This proves equality
with the induced topology. It is why one can dispense with the powerset-sized blocks.

## 4. Local compactness

For a height $t$ and a finite set $F$ take the family $L(t,F)$ of all selected parameter labels at
$t$ whose **strict** upper sets miss $F$. This is compact in $H$.

To see this, take an ultrafilter concentrated on $L(t,F)$. A principal ultrafilter is immediate. For
a free ultrafilter choose a witnessing parameter for each of its points, and take their
coordinatewise limit $(g,E)$. Since $X$ is upper, $E\subseteq X$. Also $E\cap F=\varnothing$. Choose
a selected label $x$ for that parameter. For each $w\notin\uparrow x$, the selected points are
eventually different from $w$ by freeness, and their strict upper sets eventually omit $w$ by the
limit formula. A finite intersection of these conditions puts them in any prescribed basic
neighbourhood of $x$, since the heights already agree. Thus the ultrafilter tends to $x\in L(t,F)$.
This proof allows all the copies of a label at different ranks.

Given $z\in X\cap W(s,F)$, choose $s<t<h(z)$ different from every height in $F$. Then
$$
 z\in X\cap W(t,F)\subseteq \uparrow L(t,F)\subseteq X\cap W(s,F).
$$
For the first inclusion into the saturation, take the parameter with strict upper set $\uparrow y$
for $y\in X\cap W(t,F)$. For the other inclusion, the choice of $t$ ensures the labels themselves
also miss $F$, so excluding $F$ from the strict upper sets is enough. Saturating preserves
compactness since opens are upper. The compact set lies in $X$, so it is also compact in the induced
topology.

## 5. The game and the failures of separation

At target $x$, pick $t_n$ increasing strictly to $h(x)$. At move $n$, require height greater than
$t_n$, and exclude the principal ideals of the first $n$ successors of each previous reply, omitting
the exclusions that would remove $x$. This is a legal neighbourhood. If some $w\notin\uparrow x$
ever dominates a reply, its listing forces all sufficiently late replies to avoid $\downarrow w$.
Thus the replies converge to $x$. Playing always from a set whose closure contains $x$ proves
Fréchet–Urysohn directly.

Take a point of height $n$ for each $n$. The sequence tends to every point, because it eventually
exceeds the finitely many heights in any basic exclusion. Hence every two nonempty opens meet. A
generic point of the whole space would dominate every term, impossible by height monotonicity. The
opens $G_n=\{x:h(x)>n\}$ are nonempty and therefore dense, and have empty intersection. In
particular an increasing sequence with $x_n\in G_n$ would have a supremum of impossible height.

For the $G_\delta$ assertion, take any countably many neighbourhoods of $x$, refine them to basic
ones, and go to a rank above $x$ and every excluded point. A fresh maximal point at height $h(x)$
passes all tests and is not above $x$, by antitonicity of rank. There is also a bounded version.
Given $b$, pick $x$ of smaller height with strict upper set $\uparrow b$. The same construction
using a fresh label at $h(x)$ with strict upper set $\uparrow b$ gives a point below $b$ passing all
tests and outside $\uparrow x$. This shows that testing on individual principal ideals can fail too.

The Lean proof is split between
[Construction](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Construction.lean),
[Chains](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Chains.lean),
[Basis](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Basis.lean),
[Compact](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Compact.lean),
[Scott](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Scott.lean),
[Games](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Games.lean) and
[Counterexample](../../../../lean/TopologyByExample/Theorems/ScottGames/SequentialScott/Counterexample.lean).
For the precise bounded obstruction see `Selected.no_bounded_tests`.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
