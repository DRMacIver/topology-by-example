---
name: Small ω-hitting subfamilies in the Laver model
kind: general
status: lean
lean: TopologyByExample.Forcing.laverPrinciplesIn_laver
references:
  - source: miller-tsaban-laver
    locator: 'Lemma 3.5 and Proposition 3.7'
    note: 'The small subfamily property in terms of ω-splitting and ω-hitting.'
---
## Statement

Start with a countable transitive model $M$ of ZFC and
[CH](../axioms/ch.md). The countable support iteration of Laver
forcing of length $\omega_2^M$ satisfies
[small $\omega$-hitting subfamilies and a large bounding number](../axioms/laver-principles.md).

## Proof

Write $P_\alpha$ for the iteration through the stages below $\alpha$,
$G_\alpha$ for the restricted generic filter and $M_\alpha=M[G_\alpha]$.
Let $\lambda=\omega_2^M$. We use the following features of this iteration.

* The iteration is proper and has the $\aleph_2$ chain condition. In
  particular $\omega_1$ and $\omega_2$ are preserved.
* Each $M_\alpha$ with $\alpha<\lambda$ satisfies CH.
* Any family of at most $\aleph_1$ functions from $\mathbb N$ to
  $\mathbb N$ in the final extension has all its members in some
  $M_\alpha$ with $\alpha<\lambda$. The Laver real added at stage
  $\alpha$ eventually dominates them all. This proves $\mathfrak b>\aleph_1$.

It remains to find a small $\omega$-hitting subfamily. We first find
a family at an early stage which passes the tests available there, then
show it continues to pass new tests.

### Reflection

Fix an $\omega$-hitting family $\mathcal H$ in $M_\lambda$ and a name
$\dot{\mathcal H}$ for it. A test is a subset of $\mathbb N^2$ with
all rows infinite. We say a member of $\mathcal H$ passes a test if
its intersection with each row is infinite.

Code a subset of a countable ground set by a name consisting of pairs
$(\check i,p)$, with $p$ witnessing membership of $i$. At an ordinal
$\delta\le\lambda$ of uncountable cofinality in $M_\lambda$, every
such subset in $M_\delta$ already appears before $\delta$. Indeed,
choose one condition in the generic for every positive bit of a name
at $\delta$. The union of their supports is bounded below $\delta$.
Restrict the name to the conditions supported below that bound.
This restriction belongs to the ground model and has the same value.

In the ground model form the relation of all pairs $(p,\tau)$ with
$\tau$ a code for a subset of $\mathbb N$ and
$p\Vdash\tau\in\dot{\mathcal H}$. At stage $\alpha$ take the values
of the codes supported below $\alpha$ for which some such $p$ lies
in $G_\alpha$. Call the resulting family $\mathcal H_\alpha$.
The relation belongs to the ground model, so $\mathcal H_\alpha$
belongs to $M_\alpha$. These families increase, are contained in
$\mathcal H$ and exhaust it by the preceding observation and the
truth lemma.

There are at most $\aleph_1$ tests in any $M_\beta$ for $\beta<\lambda$.
For each test there choose a member of $\mathcal H$ passing it.
By regularity of $\lambda$, the chosen members all belong to
$\mathcal H_{f(\beta)}$ for some $f(\beta)<\lambda$. These bounds
can be taken in the final extension. Indeed the tests in $M_\beta$
are the tests given by ground codes supported below $\beta$, so
we can use the least stage whose family passes all of them.
Choose $\alpha<\lambda$ of uncountable cofinality
closed under $f$, for example by iterating strict bounds for
$\omega_1$ steps. Every test at $\alpha$ appears earlier, so
$\mathcal H_\alpha$ is $\omega$-hitting there. Its size is at most
$\aleph_1$ even in the final extension.

### Preserving a hitting set at one stage

Work inside the model where we force. Take $\theta$ regular and large
enough that the power set of the forcing belongs to $H(\theta)$.
Let $N$ be a countable elementary submodel of $H(\theta)$ containing
the forcing and its order. A set is *predense below* $q$ if every
extension of $q$ is compatible with a member of the set. We call $q$
*$N$-generic* if $D\cap N$ is predense below $q$ for each dense set
$D\in N$.

Suppose $B\subseteq\mathbb N$ meets every infinite
subset of $\mathbb N$ in $N$. The set $B$ need not belong to $N$.
We want an $N$-generic condition below a given condition in $N$
which forces that $B$ still meets every infinite subset of
$\mathbb N$ in $N[G]$.

A Laver condition is a tree of finite sequences of natural numbers
with a stem. All nodes are comparable with the stem and every node
at or above the stem has infinitely many immediate successors.
A stronger tree is a subtree. A pure strengthening keeps the stem.

We prove a stronger assertion. For every table $(D_i)_{i\in\mathbb N}$
in $N$ such that $\bigcup_{i>m}D_i$ is dense for every $m$, make
$\bigcup_{i\in B}D_i$ predense below the resulting condition.
To apply this to a name in $N$, start with the columns of conditions
forcing $i$ into the name. Add a condition to every column if only
boundedly many indices remain possible below it. These completed
columns have the required density. No generic in which the value
of the name is an infinite subset of $\mathbb N$ contains one of
the added conditions.

Fix a tree $T\in N$. For a node $t$ extending the stem let $A_t$
consist of the indices $i$ for which $D_i$ is predense below a subtree
with stem $t$. We use the following tests in $N$:
$$
 A_{\mathrm{stem}(T)},\qquad
 \bigcup\{A_{t^\frown k}:k>b,\ t^\frown k\in T\}
 \quad(t\in T,\ t\supseteq\mathrm{stem}(T),\ b\in\mathbb N).
$$
Every infinite one meets $B$.

Say a tree is supported if the trees in $N$ below it are predense
there. Call $t$ good if some supported subtree with stem $t$ makes
$\bigcup_{i\in B}D_i$ predense. If $A_t$ meets $B$, elementarity
supplies a witnessing subtree in $N$, so $t$ is good. Infinitely
many good children make their parent good by joining the witnessing
trees. The same joining argument applies to a fixed index $i$.

If the stem were not good, its set of indices would be bounded by
some $m$. Call a node bad if it is not good and its indices are all
at most $m$. Beyond some bound $b$ all children of a bad node fail
to be good. The union in the second test above then misses $B$,
so is bounded by some $c$. Each index between $m+1$ and $c$ occurs
at only finitely many children, by the fixed-index joining argument.
Thus all but finitely many children are bad. Prune to a tree of bad
nodes. By density some extension belongs to $D_i$ for $i>m$.
Then $D_i$ is predense below that extension, contradicting the
badness of its stem.

This pure refinement works also starting with a supported tree.
Otherwise prune away good nodes, and take a tree in $N$ below the
original tree compatible with the pruning. Its stem belongs to the
pruning and the argument just given makes that stem good. For a
dense set in $N$ the same pruning argument works with the requirement
that its intersection with $N$ be predense. Indeed, below a tree
in $N$ a condition in the dense set below the pruning has a stem at
which elementarity supplies a condition in the dense set in $N$.

Enumerate the dense sets and the tables with the required density
in $N$. At step $n$ protect the stem and all nodes of length at
most $n$ reached from it using only the first $n$ successors at
each step. Apply the pure refinement separately to the cones at
these nodes and take their union.

Support passes to a cone at $t$. Given a subtree of the cone, take
a compatible witnessing tree in $N$ below the original tree and
restrict it at $t$. This restriction still belongs to $N$ and is
still compatible. The finitely many refined cones are predense
below their union. Otherwise, inside a tree incompatible with
each cone we could extend its stem successively outside each of
the finitely many trees, leaving the union. Thus the union retains
both support and the current predensity requirement. The intersection
of the resulting decreasing sequence is a
Laver tree by fusion and preserves each predensity requirement.
It gives the desired $N$-generic condition.

### Preserving the hitting set through the iteration

We use the following extension property. Suppose $\beta\le\gamma$,
$\beta\in N$, and $p\in P_\gamma\cap N$, with the iteration and
its order in $N$. Suppose $q\in P_\beta$ is $N$-generic and forces
that a $P_\beta$-name $\dot B$ meets every infinite subset of
$\mathbb N$ in $N[G_\beta]$. We can extend $q$ to an $N$-generic
condition $r$ at $\gamma$ with the same hitting property for
$N[G_\gamma]$. When $q\le p\mathbin{\upharpoonright}\beta$ we can
require $r\le p$.

For the induction we keep the prefix exactly, even on branches
where the prescribed continuation is impossible. We require every
extension of $r$ whose restriction to $\beta$ extends
$p\mathbin{\upharpoonright}\beta$ to extend $p$. This gives the
stated property and is immediate at $\gamma=\beta$.

We can check the hitting requirement using tables $D\subseteq
P_\gamma\times\mathbb N$ in $N$ such that below every condition
there are entries of arbitrarily large index. Each such table
defines an infinite set of indices, those read by the generic
filter. Conversely the completed tables above suffice to test
every name. Thus the requirement says that below $r$ it is dense
to extend an entry of $D$ and force its index into $\dot B$.

*Successor stages.* First apply induction up to the last coordinate.
In the prefix extension apply the one-stage result to the generic
submodel and the interpretation of $\dot B$. Use the last coordinate
of $p$ when it evaluates to a condition and the full tree otherwise.
The forcing theorem gives a name for this choice of a stronger tree.
Putting it at the last coordinate preserves genericity for $N$
by the two-step properness argument. On branches extending the
prescribed first part of $p$, the induction hypothesis ensures
that the last coordinate, if present, is valid.

For the table requirement, write a condition with last coordinate
present as $(u,\dot T)$. In the prefix extension use the table
containing $(\dot T[G],i)$ whenever $u\in G$ and
$((u,\dot T),i)\in D$. It belongs to the generic submodel.
For each bound on $i$, entries beyond that bound are dense in
the two-step order, since extensions retain the last coordinate.
Consequently their evaluations are dense in the last forcing.
Indeed, a name for a condition with no such extension would give a
two-step condition with no such extension.

Start below any extension $(v,\dot R)$ of the chosen master
condition and take a prefix generic $G$ containing $v$.
Predensity gives a quotient entry compatible with $\dot R[G]$
at an index in $\dot B[G]$. Name a common strengthening of
these trees. Strengthen the prefix below both $v$ and the first
coordinate of the entry to force the two comparisons and the
membership in $\dot B$. This gives the required extension in
the original iteration.

*Limit stages.* Choose stages in $N$ starting at $\beta$ and
cofinal in $N\cap\gamma$. Enumerate the dense sets and unbounded
tables in $N$. We construct coherent master conditions at the
chosen stages. Below each prefix keep a dense set of alternatives,
each labelled by a continuation $s\in P_\gamma\cap N$ whose
restriction it extends. Compatible alternatives have the same
label. Initially label every prefix extending the restriction
of $p$ by $p$, and every incompatible prefix by the trivial
continuation.

At stage $\xi$, work below one such alternative. For a table $D$
project the possible indices to the prefix. An index $i$ is
available at $t$ if there is a $u\le s$ with $(u,i)\in D$ and
$t\le u\mathbin{\upharpoonright}\xi$. This table belongs to $N$
and has arbitrarily large entries below each prefix extending
$s\mathbin{\upharpoonright}\xi$, by splicing that prefix with
the tail of $s$. Fill all columns on incompatible prefixes.
The hitting property lets us strengthen to force an available
index into $\dot B$. We may take the witnessing continuation $u$
in $N$. Indeed, the dense set of prefixes either witnessing
availability of this fixed index or excluding it belongs to $N$.
Genericity for $N$ supplies a compatible member in $N$, which must
be on the witnessing side. Elementarity gives $u$ there.
For a dense-set requirement use the same argument with all
indices allowed on conditions in the dense set.

Refine the alternatives to a maximal antichain of such witnesses.
For each distinct new label $u$ apply induction to extend the
current master to the next stage with $u$ as its prescribed
continuation. There are only countably many labels. Mixing these
extensions along the antichain thus uses only countably many
coordinates, even if the antichain itself is uncountable.
The conditional requirement ensures that below each alternative
each strengthening of the next prefix extending that alternative
extends the restriction of its new label. Give every such
strengthening this label.
The hitting and genericity requirements hold on every alternative.

Take the union of the coherent prefixes. We claim that every
common extension $v$ of the union and an alternative at stage
$\xi_i$ extends its label $s$. Up to $\xi_i$ this holds by
construction. At each later stage the alternatives with labels
extending $s$ are dense below the corresponding restriction of
$v$. This follows by induction, since compatible alternatives have
the same label and a stronger prefix can be spliced with the
unchanged tail of a condition.

The support of $s$ is countable and belongs to $N$, hence is
contained in $N\cap\gamma$. For a coordinate $\eta$ in this
support with $\xi_j\le\eta<\xi_{j+1}$ and $j\ge i$, take a
generic at $\eta$ containing $v\mathbin{\upharpoonright}\eta$.
Its restriction at $\xi_j$ selects an antichain member with new
label $u\le s$. Strengthen $v\mathbin{\upharpoonright}\eta$
in this generic below the selected alternative and splice back
the unchanged tail of $v$. The comparison at $\xi_{j+1}$ now
gives $v(\eta)\le u(\eta)\le s(\eta)$ after evaluation.
This proves the claim at every coordinate.

Every extension of the union can be strengthened to select an
alternative for a given requirement. The claim therefore gives
genericity, the required table entries and the conditional
comparison with $p$. This completes the induction.

### Applying preservation

If $\mathcal H_\alpha$ failed a test in the final extension,
choose a condition $p$ forcing this failure whose restriction
to $\alpha$ forces that the family is $\omega$-hitting there.
Take a countable elementary submodel containing $p$, the test
name, the stage and the relevant forcing orders.
By properness take a prefix master below
$p\mathbin{\upharpoonright}\alpha$. In the prefix extension
the generic submodel is countable. Choose a member $B$ of
$\mathcal H_\alpha$ meeting all its infinite subsets of
$\mathbb N$, and strengthen the prefix to fix a name for it.
Apply the extension property with this name.

In the full extension through the resulting condition, every
tail of every row of the test is in the generic submodel.
Each is infinite and meets $B$. Hence $B$ passes the test,
contradicting the choice of $p$. The family $\mathcal H_\alpha$
is the required subfamily. $\blacksquare$
