# Michael modifications of concentrated sets

## Literature

Szewczak and Tsaban, *Products of general Menger spaces*,
arXiv:1607.01687v2, §2 (especially Lemma 2.2 and Proposition 2.4),
use the Michael topology with a countable set of finite subsets of
the natural numbers and a family of infinite sets. Their concentration
and diagonal arguments suggest separating the retained subspace $D$
from the set $L$ of points to be added. Just, Miller, Scheepers
and Szeptycki, *The combinatorics of open covers (II)*,
arXiv:math/9509211v1, Lemma 2.6 and Theorem 2.12, study selection
properties of Luzin sets in the ordinary subspace topology. Here we
ask what happens after isolating $L\setminus D$.

## The examples

Lindelöfness in the modification amounts to Lindelöfness of $D$
and countable complement in $L$ of every ordinary open neighbourhood
of $D$. An open cover first covers $D$ by countably many sets, after
which only countably many isolated points need to be covered. The
converse follows by adjoining singletons to such a neighbourhood.
If $D$ and $L$ are disjoint the diagonal over $L$ is closed discrete
in the product of the modification and the ordinary subspace $L$,
provided the ambient space is Hausdorff.

In the integer sequence space a Bernstein partition yields a Lindelöf
non-Menger modification in ZFC. Two CH constructions with countable
dense $D$ separate stronger selection principles. A special Luzin
set gives a Rothberger modification failing the $\omega$-Menger
property by a continuous sumset obstruction. For a Luzin sequence
whose increasing tuples eventually meet each prescribed residual set,
make one selection from each $\omega$-cover, covering finite subsets
of $D$ together with a fixed finite set. The corresponding ordinary
opens cover a dense open set of tuples in each dimension, so the
selection also handles all tuples far enough along the sequence.
Countably many rounds take care of the earlier indices. Two such
modifications are individually $\omega$-Rothberger and their product
maps continuously onto the non-Menger integer sequence space.

## Verification and related problems

The 90 original claims passed the compiled-library checks, and the
47 records had a separate mathematical review. The generic example
also addresses the CH direction of TBE-OP-11444, already
credited in its solution record. The related fan example for TBE-OP-11406 is
treated in #1840. No further points are claimed here.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
