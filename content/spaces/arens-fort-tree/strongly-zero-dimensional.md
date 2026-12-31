---
value: true
status: lean
lean: instance
---
Let $A$ and $B$ be disjoint zero sets, given by continuous real functions
$f$ and $g$ respectively. Take the open neighbourhoods
$$
U=\{2|f|<|g|\}, \qquad V=\{2|g|<|f|\}.
$$
Their closures are disjoint, since both weak inequalities can hold
only at a common zero.

Colour finite words red or blue, starting at the empty word. Colour a
word red if its row has a tail in $U$, and blue if its row has a tail
in $V$. These two instructions cannot conflict. If neither applies,
inherit the colour of the preceding word, using blue as the default at
the empty word.

Along each branch the colours eventually stabilize. Indeed, the tip
lies outside the closure of $U$ or outside the closure of $V$. In the
first case the tip has a neighbourhood missing $U$, so no sufficiently
late row can have a tail in $U$. From then on the only possible change
is from red to blue. The second case is symmetric.

Give each tip the eventual colour of its branch. Tips in $A$ are red,
and tips in $B$ are blue. Give each isolated point the colour of its
word, overriding this rule on $A$ and $B$ to make them red and blue
respectively.

The red set is clopen. At a red tip, the rows eventually have red
colour and the closed set $B$ misses a neighbourhood, so every
sufficiently late row has a red tail. The same argument at a blue tip
uses $A$. Thus the red set separates $A$ from $B$. $\blacksquare$
