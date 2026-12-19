---
name: Guessing rows of countable sets
order: 1
status: lean
lean: TopologyByExample.ScottLadder.exists_system
---
## Statement

Under [diamond](../../../axioms/diamond.md) there are rows satisfying
the two conditions in the [definition of the space](../index.md).

## Proof

Take a diamond sequence $(D_\alpha)_{\alpha<\omega_1}$. List the
countable subsets of $\omega_1$ as $(S_i)_{i<\omega_1}$, allowing
repetitions. Indeed, each such set is bounded in $\omega_1$, so it
occurs as $D_\alpha$ at some later stage.

At a nonzero countable limit $\alpha$ consider the nonempty $S_i$
for $i\in D_\alpha$ that are bounded strictly below $\alpha$.
If these include sets wholly above every $\beta<\alpha$, choose
the blocks of the row from them in succession. Take each block
above the preceding one and above the corresponding term of a
fixed sequence cofinal in $\alpha$. Otherwise leave $\alpha$
without a row.

For any $f:\omega_1\to\omega_1$, the nonzero countable limits
$\alpha$ with $f[\alpha]\subseteq\alpha$ form a closed unbounded set.
Indeed, limits of such ordinals have the same property. Starting above
any given ordinal, repeatedly take a larger countable ordinal exceeding
all values of $f$ below the current ordinal. The supremum works.
Guessing the empty set on this closed unbounded set gives the second
property.

For the first, let $\mathcal A$ be a family as in the definition.
For each $\beta<\omega_1$ choose $S_i\in\mathcal A$ wholly above
$\beta$ and take $f(\beta)$ larger than $i$ and all elements of $S_i$.
Choose a nonzero limit closure point $\alpha$ of $f$ at which diamond
guesses $\{i:S_i\in\mathcal A\}$. Then all the choices for
$\beta<\alpha$ occur among the available blocks. A row was therefore
chosen there, entirely from $\mathcal A$. $\blacksquare$
