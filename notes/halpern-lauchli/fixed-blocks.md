# The fixed block-size condition at $\omega^2$

**Status.** Informal counterexample to the auxiliary condition $S(\omega^2+1)$.
The proof of the [product theorem](README.md) avoids this condition.

For context, a nonempty finite $t\subseteq A$ is a hit if at some level
$k>\max t$ no larger than the next element of $A$, the colour $g(k,t,\cdot)$
is constant on $P\upharpoonright k$. The condition $S(\omega^2+1)$ asks
for a nonempty perfect $P$, an infinite $A$, and a partial labelling
$\ell(t)\leq\omega^2$ on finite subsets of $A$ with $\ell(\varnothing)=\omega^2$.
Whenever $\ell(t)>0$, there must be a positive integer $i(t)$ such that
every extension by exactly $i(t)$ elements of $A$ above $t$ gives a labelled
hit. Moreover, for each $y<\ell(t)$ the label after such an extension must
be at least $y$ once its first new element is sufficiently large.

Read a finite increasing sequence in consecutive blocks, each of length
one more than its first entry. The last block may be incomplete. Number the
blocks starting at zero. For nonempty $t\subseteq k$ let $j(t)$ be the block
containing its last entry and put
$$
g(k,t,u)=u(j(t)).
$$
This is defined since $j(t)<|t|\leq k$. Put $g(k,\varnothing,u)=0$.

Fix any nonempty perfect set $P$. There is a coordinate $d$ at which two
points of $P$ differ. Whenever $j(t)=d$, the two points witness failure of
constancy for every $k>\max t$, so $t$ cannot be a hit for any $A$.

Consider only histories $t$ that have not yet begun block $d$, including the
empty history. Let $c$ be the number of completed blocks. Define
$$
H(t)=
\begin{cases}
\omega\cdot(d-c) & \text{at a block boundary},\\
\omega\cdot(d-c-1)+r & \text{inside a block with }r>0\text{ places left}.
\end{cases}
$$
For any fixed positive $i$ append a set $s$ of size $i$ above $t$ with
$\min s>i$. A block begun in $s$ cannot be completed in $s$. Thus, if the
extension begins block $d$, it ends there and is not a hit. Otherwise
$H(t\cup s)<H(t)$. Indeed, staying in an incomplete block decreases the
finite remainder, completing it exactly reduces that remainder to zero,
and starting a new block decreases the coefficient of $\omega$.

If $S(\omega^2+1)$ held, choose a labelled $t$ before block $d$ with
$\ell(t)>H(t)$ and $H(t)$ minimal. This is possible because
$H(\varnothing)=\omega\cdot d<\omega^2$. Apply the condition with
$y=H(t)$ and choose $i(t)$ sufficiently late new elements of $A$ with
minimum also exceeding $i(t)$. The result must be a hit, hence is still
before block $d$, and satisfies
$$
\ell(t\cup s)\ \geq\ H(t)\ >\ H(t\cup s).
$$
This contradicts minimality, proving the failure of $S(\omega^2+1)$.

The same colouring satisfies the one-tree conclusion directly. Take all
branches with every even coordinate fixed to zero, and take $A=\omega$.
In every infinite $B$, the element immediately after each completed
even-numbered block is a successful level in $B$ of colour zero.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
