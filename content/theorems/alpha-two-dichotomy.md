---
name: A dichotomy for hereditary families with simultaneous infinite intersections
kind: general
axioms: [pfa]
status: lean
lean: TopologyByExample.AlphaDichotomy.partition
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $\mathcal I$
be a family of subsets of a set $X$, closed under taking subsets.
Suppose that for every sequence of infinite members of $\mathcal I$
some $B\in\mathcal I$ meets each of them in an infinite set.
Write
$$
\mathcal I^\perp=\{A\subseteq X: A\cap B\text{ is finite for every }
 B\in\mathcal I\}.
$$
Then at least one of the following holds.

1. Some uncountable subset of $X$ belongs to $\mathcal I^{\perp\perp}$.
2. Countably many members of $\mathcal I^\perp$ cover $X$.

## Proof

Call members of $\mathcal I^\perp$ *small*. Suppose countably many
small sets cannot cover $X$. Each nonsmall $A$ contains a countably
infinite member $S_A$ of $\mathcal I$. Indeed, take a countably
infinite subset of $A\cap B$ for a suitable $B\in\mathcal I$.

### Supports

For a predicate $P$ on finite subsets of $X$ define $P_0=P$ and
let $P_{n+1}(w)$ mean that the test
$$
T(P,n,w)=\{x\in X:P_n(w\cup\{x\})\}
$$
is nonsmall.

A support $M$ is a countable collection of codes. Use distinct
kinds of codes for points, subsets of $X$, predicates, countable
ordinals and sequences of codes. Require $M$ to name the empty
set and to satisfy the following rules.

* With a sequence, record all its terms.
* Record singletons of named points and intersections of two named
  sets.
* For a named nonsmall $A$, record $S_A$ and all its points.
* For each named $P$ and finite set $w$ of named points, record all
  the tests $T(P,n,w)$.

Each finite set of premises gives countably many codes. Thus
iterating the rules countably often extends any countable collection
of codes to a support.

Fix four labels for each support $M$.

* A code enumerating $M$.
* A countable ordinal $h(M)$ above all ordinals named by $M$.
* A point $x_M$ outside every small set named by $M$.
* A set $B_M\in\mathcal I$ meeting each named infinite member of
  $\mathcal I$ infinitely often.

The last choice uses the hypothesis on sequences. There is at least
one infinite member of $\mathcal I$, since $X$ is nonsmall.

### The order

Conditions are finite chains of supports in strictly increasing
order of height. Each support must record all four labels of each
earlier one. Thus it contains all the earlier codes and its chosen
point differs from all the earlier points.

An extension keeps the old supports. For every new $L$ inserted
below an old $N$, require $x_L\in B_N$. This order is transitive.
Appending a support at the top requires only that it record all
the earlier labels.

### Properness

For a set $E$ of conditions and an initial chain $a$, define $P(w)$
to mean that some condition in $E$ begins with $a$ and all its
further supports $L$ have $x_L\in w$. For each such $w$ fix one
witness.

In the [properness game](../axioms/pfa.md), start with the labels
of the initial condition. After each move close the collection under
the support rules and the following additional rules for all the
dense sets $E$ played so far. Record the predicate just described
for every chain $a$ whose labels are recorded. For each finite set
$w$ of named points satisfying this predicate, record the labels of
its witness. The closure is again countable. Respond with the
countably many conditions whose labels are now recorded.

The union $M$ of the successive collections is a support satisfying
all the rules, since any finite set of premises has appeared at
some stage. Append $M$ above the initial condition. Given any
further extension and any played dense set $E$, extend once more
to a condition $p\in E$. Write $a$ for the part of $p$ below $M$
and $b$ for the rest, starting with $M$. All labels in $a$ are
recorded by $M$, so $M$ names the predicate $P$ for $E,a$.

The set of points of the supports in $b$ satisfies $P$, with
witness $p$. Remove those points in reverse order. When removing
$x_N$ from a set satisfying $P_n$, write $w$ for what remains.
Then $x_N\in T(P,n,w)$. The support $N$ records $P$ and all
points of $w$, hence also this test. Since $x_N$ avoids all
small sets recorded by $N$, the test is nonsmall. Thus
$P_{n+1}(w)$ holds. After all removals we have $P_{|b|}(\varnothing)$.

Now reverse these steps using points named by $M$ and belonging
to every $B_N$ for $N$ in $b$. Indeed, at each step the required
test $A$ is nonsmall and recorded by $M$. Start with $S_A$ and
intersect successively with the sets $B_N$ in increasing order.
Each intersection remains an infinite member of $\mathcal I$,
since each support records the preceding intersection. A point
of the final intersection works, and is named by $M$.

We end with a finite set satisfying $P$ whose witness was recorded
by $M$, hence appeared in a response. Append $b$ to that witness.
This extends the witness, and it extends $p$ because every newly
inserted point lies in every required $B_N$. This proves predensity
and hence properness.

### The uncountable set

For each $\alpha<\omega_1$ it is dense to have a support of height
above $\alpha$. Append one recording $\alpha$ and all the old
labels. By the forcing axiom there is a filter meeting all these
requirements. Its supports form one chain of unbounded height.
Their distinct points form an uncountable set $Y$.

Each countable $T\subseteq Y$ lies below some support $N$ in this
chain. Fix a condition in the filter containing $N$. Every earlier
support absent from that condition occurs in a common extension
with it, so its point belongs to $B_N$. Consequently $T\setminus B_N$
is finite. An infinite intersection of $Y$ with a small set would
contain such a $T$ infinite, contradicting $B_N\in\mathcal I$.
Thus $Y\in\mathcal I^{\perp\perp}$. $\blacksquare$
