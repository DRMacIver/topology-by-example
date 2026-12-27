# Dendrites with infinitely many branches but finitely many on each arc

If every arc meets the branch set B finitely, every accumulation point p
of B sees infinitely many directions containing branches. Indeed for any
one direction D containing a branch q, all branches x in D have a median
with q and p which is different from p, lies on [p,q], and is either
x, q or another branch. Hence B∩D is covered by the finitely many closed
upper cones based at members of (B∩[p,q]) minus p. None contains p. If
only finitely many directions met B, this would exclude accumulation at p.
Three such directions already make p a branch. Thus B is closed.

We only need a finite nonempty subset F of the derived set of B invariant
under continuous injections of X into itself taking B into B. Zorn's lemma
gives a minimal nonempty closed invariant subset of that derivative by
compactness. Its own derivative is again invariant. If the minimal set is
infinite that derivative is nonempty, hence the original set is perfect,
contradicting countability of B. This replaces transfinite ranks.

Choose a point p of F. A direction at p is called simple if it contains
no branch. If p has any simple direction, delete all its simple directions.
If p has none, prune one branching direction down to a single arc starting
at p. In this case choose the direction from an increasing subsequence as
described below. The resulting subdendrite K retains p as a branch, yet
reverses the truth of existence of a simple direction there. At every
other retained branch q this property is unchanged: the direction
containing p remains nonsimple, and all other directions are unchanged.
Each branch of K is a branch of X. A homeomorphism X→K composed with
inclusion would induce a permutation of F which preserves the simple
direction property except at p, impossible, by following its finite cycle.
This argument permits removing entire subtrees rather than adding new ones.

The set K is closed since deleted portions are unions of open directions
or the difference between an open direction and a closed arc. It contains
every arc from p to a retained point, so is connected. X maps monotonically
onto K by inclusion of K's cut order. To go back choose a countable arc
dense set A in X and an increasing sequence D_n of distinct branching
directions under embeddability of their rooted positions in A. Obtain this
by the countable tree comparison theorem. If pruning one direction take
D_0. Send D_n's cuts into D_{2n+1}, and the cuts of each simple direction
into a distinct unused D_{2n+2}. This is possible since a simple direction
is totally ordered, the countable family of directions consists of
disjoint nonempty opens, and each target contains a nondegenerate
interval. All other branching directions are left unchanged. Distinct
directions are incomparable in the rooted order. Thus this gives an
order embedding of A into K, and the cut tests supply a monotone
surjection K→X.

A uniform pruning can always discard D_0 and all simple directions.
Retain p together with all other branching directions, plus the arc from
p to a tip t, chosen equal to p if there is a simple direction and equal
to a point in D_0 otherwise. In each direction not wholly retained the
remaining points are linearly ordered. Hence none is a branch: a branch
there would have two incomparable upper points in that direction by
two_away. In each retained direction all branch points remain branches
by the same lemma, lifting the two upper witnesses along with p. The
existence of a simple direction at any retained branch q≠p is tested using
only points in its p-direction. Indeed a simple direction at q must avoid
the other branch p, so q lies on the arc from p to all its points.

The three claims about the invariant set, the pruning and nonisolation were checked after integration. The case of an arc containing infinitely many branch points requires a separate argument.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
