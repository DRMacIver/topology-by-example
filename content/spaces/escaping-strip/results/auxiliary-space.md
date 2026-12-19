---
name: The auxiliary space and the omitted heights
order: 1
status: lean
lean: TopologyByExample.Escaping.Base.exists_base
---
## Statement

Assume [diamond](../../../axioms/diamond.md). There is a first countable
Hausdorff topology $Y$ on $I=\omega_1$ with a countable compact open
neighbourhood $D_i$ of each $i$, countable closed sets $E_i$ meeting
each $D_j$ in a finite set, and a function $d\colon I\to(0,1)$ with
the following properties. Put $G_i=D_i\cup E_i$.

1. Each uncountable subset of $I$ contains some infinite $E_i$.
2. Every countable closed subset of $Y$ lies in a finite union of the $G_i$.
3. Given $0<h<1$ and uncountable sets $A_n\subseteq I$ for $n\in\mathbb N$,
   there are arbitrarily large $i$ with $d(i)=h$ and
   $i\in\bigcap_n\overline{A_n}$ in $Y$.
4. Let $\mathcal U_m$, $m\in\mathbb N$, be families of subsets of $I$.
   Suppose that for each $m$ and finite $F\subseteq I$ there is a
   $C\in\mathcal U_m$ contained in a finite union of the $D_i$ and
   disjoint from $\bigcup_{i\in F}G_i$. Then one can choose
   $C_m\in\mathcal U_m$ so that for each finite $F\subseteq I$,
   arbitrarily late $C_m$ miss $\bigcup_{i\in F}G_i$.

## Proof

We construct $Y$ by adding one point at a time. To obtain the last
property we make selections at countable stages and ensure that each
new $G_i$ preserves all earlier selections.

*The guesses.* At a countable limit ordinal $a$ we want one of four
kinds of data. The first two each give a subset of $a$. The third
gives a height $h$ and a sequence of subsets of $a$. The fourth gives
a sequence of families of countable subsets of $I$.

Use an injection $\mathbb N\times I\to I$ to code these data as sets
of ordinals. Reserve the first column for a marker distinguishing the
first three kinds and specifying the height in the third case. This
is possible since [diamond implies the continuum hypothesis](../../../theorems/diamond-implies-ch.md).
In the remaining columns put the given set or sequence of sets.
For the fourth kind use no marker. In column $m+1$ put the codes of
the members of family $m$, using a fixed injection from the countable
subsets of $I$ into $I$. Such an injection exists since
$\aleph_1^{\aleph_0}=\aleph_1$ under the continuum hypothesis.

Apply diamond to these codes. For any given input the guess is correct
at arbitrarily large countable limit ordinals $a$, in the following
sense. For the first three kinds we read the marker and all the given
sets restricted to $a$. For the fourth we read precisely the members
of each family whose full codes, including the column, lie below $a$.
Indeed we can require $a$ to exceed the marker and be closed under
the coding of each column and any further countable list of functions
of finitely many ordinals. Such limits form a club. Closure is preserved
at increasing suprema, and starting above any given bound we can take
successively larger countable ordinals exceeding all function values on
earlier arguments, then take the supremum after countably many steps.

*Preserving selections.* At stage $a$ the earlier space is open and has
a base of compact clopen sets. We have $G_i\subseteq i+1$ for $i<a$.
At limit stages take the union of the earlier bases. Each selection
already made is a sequence $(C_m)$ satisfying two conditions.

* Each $C_m$ lies in a finite union of earlier generators $G_i$.
* For each finite $F\subseteq a$ and each $n$ there is some $m\ge n$
  for which $C_m$ misses $\bigcup_{i\in F}G_i$.

These conditions persist at limits by finiteness. They are preserved
if we add $a$ as an isolated point with $D_a=\{a\}$ and $E_a=\emptyset$,
since earlier choices omit $a$.

For the other extensions call a subset of $a$ *large* if no finite
union of earlier generators covers it. Given large sets $B_k$,
$k\in\mathbb N$, we choose $t_k\in B_k$ and compact clopen
neighbourhoods $N_k\subseteq D_{t_k}$ of $t_k$. The $N_k$ must
eventually miss each earlier $G_i$, and adding
$\{a\}\cup\bigcup_k N_k$ as a generator must preserve all selections.

Keep an increasing finite list of indices to avoid. Put every earlier
index on the list eventually. Schedule one step for each triple
consisting of an earlier selection $(C_m)$, a finite $F\subseteq a$
and $n\in\mathbb N$. There are at most countably many such triples,
so we can do this with at most one triple per step. At step $k$,
if a triple is scheduled, choose $m\ge n$ so that $C_m$ misses
the generators indexed by $F$ and by all $t_l$ for $l<k$. Add the
indices of a finite cover of $C_m$ by earlier generators to the list.
Now choose $t_k\in B_k$ outside the listed generators and $N_k$ missing them,
using largeness and closedness. Add $t_k$ to the list for subsequent
steps. The points are distinct. For each triple the chosen $C_m$
misses every earlier piece by the choice of $m$, and all later pieces,
including $N_k$, by the avoidance list. This proves both requirements.

*Two extensions.* We can take $D_a=\{a\}$ and $E_a=\{t_k:k\in\mathbb N\}$,
making $a$ isolated. The new $E_a$ meets each earlier $D_i$ finitely,
so it is closed and discrete.

Alternatively take $E_a=\emptyset$ and give $a$ the neighbourhood base
$$
V_l=\{a\}\cup\bigcup_{k\ge l}N_k,\qquad l\in\mathbb N,
$$
with $D_a=V_0$. Each $V_l$ is compact since a neighbourhood of $a$
leaves only finitely many compact pieces to cover. A sufficiently late
$V_l$ misses any fixed earlier $G_i$, preserving closedness of each
$E_i$ and separating $a$ from every earlier point. Thus the enlarged
space is Hausdorff and the compact open neighbourhoods remain clopen.
Each earlier $E_i$ meets $D_a$ finitely since it meets only finitely
many $N_k$ and each lies in some $D_{t_k}$.

In either extension $G_a$ is contained in $\{a\}\cup\bigcup_k N_k$,
so we preserve all earlier selections.

*Using the guesses.* Unless a rule below applies, add an isolated
point with empty $E_a$. Take $d(a)=1/2$ unless the third rule specifies a height.

1. For a large set in the first kind of guess use it as every $B_k$
   and take the first extension. For any uncountable set $A$ we can
   require a correct guess at a limit $a$ with $A\cap a$ cofinal in
   $a$, by closing under a function choosing a larger point of $A$.
   The trace is large since each earlier $G_i$ is bounded below $a$.
   This gives the first property.
2. For a large set in the second kind use it as every $B_k$ and take
   the second extension. If a countable closed set escaped all finite
   unions of generators, a correct guess strictly above it would put
   a new point in its closure. This proves the second property.
3. When all sets in the third kind are large, use each infinitely often
   among the $B_k$, take the second extension and set $d(a)=h$.
   For uncountable inputs we can again require all traces to be cofinal
   simultaneously. At every such correct guess, $a$ is in the closure
   of each input.
4. For the fourth kind suppose that for every $m$ and finite $F\subseteq a$
   the guessed family at $m$ has a member covered by finitely many earlier
   $D_i$ and missing $\bigcup_{i\in F}G_i$. Choose increasing finite sets
   $F_m$ exhausting $a$. Choose such a member $C_m$ for each $m,F_m$.
   This gives a selection satisfying both conditions. Add $a$ isolated
   with $E_a=\emptyset$, so the new selection also misses $G_a$.

For families satisfying the hypothesis of the fourth property, fix
one witness and a finite cover by the $D_i$ for each $m,F$. Each witness is countable. Guess
the families of these witnesses.
Require the correct stage $a$ to be closed under the full code of the
witness and all the indices of its finite cover as functions of $m$
and the finite list of elements of $F$. Then the fourth rule applies,
and the selection remains valid throughout the construction.
$\blacksquare$
