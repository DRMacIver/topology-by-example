---
name: Passing between labelled open covers and arbitrary open covers
kind: general
concerns:
  properties: [menger, rothberger, strategically-menger, strategically-rothberger, markov-menger, markov-rothberger]
status: lean
lean: TopologyByExample.CoverGames.Selection.win_iff_point
---
## Statement

Let $B_a$ be open in $Y$ for each label $a\in D$. Suppose that for
each proper open $W$ and each $y\in W$ there is an $a\in D$ with
$y\in B_a\subseteq W$. Different labels may name the same set.

In the labelled game each offer is a nonempty $C\subseteq D$ with
$\bigcup_{a\in C}B_a=Y$. The second player chooses one label per offer,
or finitely many per offer, aiming to cover $Y$ in countably many
turns. The ordinary game uses all nonempty open covers of $Y$, allowing
$Y$ itself as a member.

The second player can win the labelled game exactly when the second
player can win the ordinary game, with the same response size and
information. Here the information consists of the inning number and
one of the following.

* The entire sequence of offers given in advance.
* All offers through the current turn.
* The current offer and its immediate predecessor, if any.
* The current offer alone.

## Proof

*From ordinary covers to labelled covers.* Replace each offered family
of labels by the corresponding family of opens. For each set selected
return a representative label from the current offer, fixing all
representatives in advance.

*From labelled covers to ordinary covers.* For each open cover
$\mathcal V$ take all $a\in D$ with $B_a$ contained in some
$V\in\mathcal V$. If $Y\notin\mathcal V$, these labels cover $Y$ by
hypothesis. The family is then nonempty since any nonempty cover
of the empty space contains the whole space. Thus if no labelled
offer exists, every ordinary cover contains $Y$ and taking $Y$ wins.
Otherwise the labels also form a legal offer when $Y\in\mathcal V$,
since all labels occur.

Use the labelled rule and enlarge each selected $B_a$ to a member
of the original cover by a fixed choice rule. Both translations
use only information allowed at that turn. The image of a finite
response is finite and the image of a singleton is a singleton.
$\blacksquare$
