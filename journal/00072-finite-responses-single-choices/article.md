Suppose that for every sequence of nonempty open covers of a space
given in advance you can choose one member of each and cover the
space. This is the **Rothberger property**. Suppose also that when
covers come one by one, each depending on the choices already made,
you have a winning strategy if you may take finitely many members
each turn.

Can you still win taking just one? Yes. The difficulty is that once
you have taken the first member of a planned finite response, the
other members may never be offered again.

### A cover nobody played

Fix the history seen by the finite-choice strategy. For every possible
next cover $\mathcal U$ it has an answer $H(\mathcal U)$. It suffices
to collect the whole of **any one** of these answers. The witness
$\mathcal U$ can be chosen afterwards.

Suppose the opponent could keep the collection incomplete forever.
Pawlikowski’s theorem gives a play against that opponent on which the
single choices cover the space. Call this cover $\mathcal V$. Now
$H(\mathcal V)$ is a finite subset of the very choices made in the
play. At some finite time the collection was complete after all.

The paper shows why failure to force completion would give precisely
such an opponent. Repeating the argument in successive finite blocks
lets a player making one choice at a time simulate an entire winning
play of the finite-choice game.

### Which sets need covering?

For an ordinary cover each point must lie in one member. An
$\omega$-cover must put each finite set inside one member, and a
$k$-cover must do so for each compact set. The same theorem holds for
any prescribed family of targets. Regard the targets themselves as
points of a space. An open set $U$ on the original space names the
open set of targets contained in $U$. This change of viewpoint also
gives an exact test for winning with only the current cover and inning
number. On a $T_1$ space such a single-choice strategy exists precisely
when there is a countable subfamily of targets such that every
target is contained in some member of that subfamily.

The distinction matters even on a compact Hausdorff space. Adjoin one
point to an uncountable discrete set and give that point cofinite
neighbourhoods. In the ordinary game a single choice covering the added
point leaves only finitely many points to deal with. Remembering those
points gives a winning strategy. With only the current cover and inning
number, finite choices still work by compactness, while single choices
fail the countability test.
