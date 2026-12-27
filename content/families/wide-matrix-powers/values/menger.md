---
property: menger
value: true
when: [single, nonempty, variations]
status: lean
lean: TopologyByExample.PowerRows.single_menger
lean_proof: "TopologyByExample.PowerRows.single_menger m A h_variations"
---
Write $X=X_M$, identifying a tuple with its single entry. For each
open cover $\mathcal U_n$ take a countable cover by basic cylinders
refining it, using [Lindelöfness](single-hereditarily-lindelof.md).
Let $D$ be the union of the finite supports so obtained. It is
countable, so some countable height $a$ distinguishes all its columns
by their initial segments.

Consider tests $(p,B)$, where $p$ is a realizable condition on cones
of height at most $a$ meeting $D$, and $B$ is a finite subset of $D$
outside those cones. Only countably many cones are allowed and only
countably many tests occur. Assign one test to each turn, using all
tests.

At the turn assigned to $(p,B)$ take a row $y$ realizing $p$, together
with finitely many rows giving [all changes on $B$ within the projection
to $D$](../results/changes.md). For each of these rows choose a cylinder
of the refinement and select a member of $\mathcal U_n$ containing
that cylinder. Let $E$ be the union of their finite supports with $B$
removed. Every row agreeing with $y$ on $E$ belongs to some selected
member, since its bits on $B$ agree with one of the variations. Let
$q_n$ require the bits of $y$ throughout the cones of height $a$
around $E$.

Every realizable condition $r$ is compatible with some $q_n$. Indeed,
let $p$ consist of its requirements at heights at most $a$ meeting
$D$. Each higher cone meets the height-$a$ cone of at most one member
of $D$. Put all these exceptional columns outside the cones of $p$
into $B$. At the turn for $(p,B)$ every cone of $q_n$ meeting a cone
of $r$ agrees with it. For a lower cone this follows from $p$. A
higher cone can meet such a cone only inside one already prescribed
by $p$, and $r$ is realizable.

All sufficiently late rows decide $\{q_n:n\in\mathbb N\}$. No realizable
condition is incompatible with all its members, so these rows realize
some $q_n$ and are covered. Cover the countably many remaining rows
by selecting at most one further member on each turn. $\blacksquare$
