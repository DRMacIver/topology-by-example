# Iterating the antichain orders along a ccc chain

Here is the preservation argument for the large-power construction
without Souslin trees. The forcing adding reals has already been
specified. We interleave the [antichain orders](promises.md) with
it in such a way that they add no countable sequences of ordinals,
even together. In particular it will be possible to put all the
forcing adding reals first. We give the no-new-sequences proof
explicitly, since properness and adding no reals at single steps
alone would not justify that conclusion.

## The two systems

Let $W$ be the model of the [pattern preparation](supports.md) with
countable alphabets and let $P_i$ be the ccc chain, $i\le\kappa$.
All alphabets are identified with $\omega$. Besides the ultrafilter
trees it has a set of $\kappa$ discrete coordinates, unboundedly many
after every cut. At these coordinates the actual order just chooses
a letter. The guide is that letter and there are no further
restrictions there. Put $W_i=W[G_i]$ where $G_i$ is the prefix
generic. Write $P_{ij}$ for the quotient from $i$ to $j$ and
$T_i=T_{[i,\kappa)}$. Recall that $P_{ij}\times T_j$ remains ccc
after any forcing preserving ccc of $T_i$, by the map to patterns
on its two parts. In particular $T_i$ is ccc in $W_i$.

In $W_i$ define another order $H_i$ with generic $F_i$.

* $H_0$ is trivial. In $W_i$ form $H_{i+1}=H_i*R(T_i)$, with the
  second step defined in $W_i[F_i]$. Keep this order as a fixed
  poset on passing to $W_{i+1}$.
* At a limit $\beta$ define $H_\beta$ in $W_\beta$. Use the
  completions of the earlier $H_i$ **in this universe**. Write
  $\pi_i^j$ for least Boolean cover along the complete embedding
  $e_i^j$. At countable cofinality take all coherent threads of
  nonzero values $b_i$ in those completions, with
  $\pi_i^j b_j=b_i$ for $i<j<\beta$, ordered coordinatewise.
  At uncountable cofinality use the direct union of the earlier
  orders, identified under the embeddings, or equivalently a dense
  presentation of the eventually direct threads.

We may always use the dense presentation of a successor by pairs
of actual conditions and names. No new arbitrary names in later
universes are adjoined to such a successor.

The embeddings remain complete in the later universes. At a thread,
restricting below a condition $d\in H_i$ below its projection is
done by meeting the later values with the images of $d$ and projecting
to the earlier cuts. This gives a condition projecting to $d$ by
$\pi(b\wedge e(d))=\pi(b)\wedge d$. For an old thread this operation
is available already where it was defined. At a successor use the
same restriction of the first coordinate and keep the second name.
Thus one can always refine to have a literal earlier condition as
projection. The reduction property persists in any outer universe
for these fixed orders. Each old condition has an old reduction at
any earlier cut, all of whose extensions there are compatible with
it. This suffices for the complete embeddings on recomputing
completions. Old Boolean values are represented by the same regular
open sets, and old joins and projections persist. We use these facts
also for restrictions to a dense presentation.

We spell out the mixing rule. If $\eta_n$ is increasing and cofinal
in $\beta$ of countable cofinality, coherent nonzero Boolean values
at the $\eta_n$ give a condition of $H_\beta$ by projection. At a
step of this construction we can therefore specify the next value
by an arbitrary name in $W_\beta$ over $H_{\eta_n}$ for a nonzero
element in the next quotient, on the current Boolean piece. Mixing
it with the current piece gives a value projecting exactly to that
piece. This also works in $H_\beta/F_\alpha$ for $\alpha<\beta$.
By two-step factorization lift the countably many quotient values
to Boolean values over $H_\alpha$, first fixing a condition of
$F_\alpha$ forcing coherence of the sequence. Restrict to that
condition, so their ground projections agree exactly. Their thread
gives the asserted condition in the quotient. The sequence of cuts
can be taken old in all uses below. This rule is used at the cut
where the thread is formed. It makes no closure assumption about
old threads under new mixtures.

## Induction and model conventions

At each $\beta$ prove, in order, the tower assertion below, preservation
of ccc of $T_\beta$, the trace assertion implying no new countable
sequences of ordinals, and [the chain condition and the auxiliary
isomorphism assertion](alignment.md). This is a simultaneous induction
on cuts. In particular all earlier $H_i$ preserve $\omega_1,\omega_2$.
At each use of $R(T_i)$ the properties of $T_i$ in the
[one-step argument](promises.md) hold. Countable sets have old
countable covers by ccc of $P_i$ and absence of new countable
sequences from $H_i$.

Take countable elementary models in sufficiently large structures
with the orders, names, well-orders and the relevant cuts. Use
[the tower convention](promises.md#masters-for-towers). In an
extension where a generic meets all model parts of dense sets,
the lift by interpretation of model names is elementary with
unchanged intersections with old sets in the model. Indeed one
uses the dense sets choosing witnesses and deciding names for
elements of a given old set. This applies automatically to ccc
extensions. Earlier model sequences in a tower still belong to
the later lifts.

Here are the transfer facts we will use.

* For $i<\beta$, $W_\beta[F_i]$ is obtained from $W_i[F_i]$ by
  the old ccc quotient $P_{i\beta}$, since $H_i$ preserves ccc
  of $T_i$. The two generic factors commute. The same is true
  starting with any earlier $F_\alpha$ and using $H_i/F_\alpha$.
  Also $P_{i\beta}\times T_\beta$ is ccc there.
* A master over the earlier universe stays master for the same
  order over the ccc lift of the model. First take its generic,
  then the ccc generic, and interpret product names in the opposite
  order. The old intersection with the order is unchanged. The
  master is also a $T_\beta$-master in the lift. After the first
  two generics, every pattern on a cover of the model coordinates
  is generic for $T_\beta$ over the lifted model by ccc, as these
  coordinates have not changed. This proves the product assertion
  by taking $T_\beta$ last. Conversely genericity over the lifted
  model implies it over the old model by restriction. Events
  asserting a particular generic trace or genericity over given
  old models thus have the same Boolean values in the later
  completions.
* Absence of new countable sequences transfers to the later ccc lift
  as well. After $H_i$ any countable sequence of ordinals in the
  further extension has a nice name over the ccc quotient with
  countably many entries, hence an old name.

## The tower assertion

For each $\alpha<\beta$ take a tower $(L_j)_{j<\lambda}$ in
$W_\alpha[F_\alpha]$ with both endpoints in all models. Write
$L_j^\gamma$ for the lift to $W_\gamma[F_\alpha]$ when
$\alpha\le\gamma\le\beta$ and $\gamma\in L_j$. A supremum of
model cuts such as $\sigma$ below need not itself be in the model.
At such a cut we use only bounded lists of conditions and membership
tests, without taking an elementary lift there. Given
$p\in L_0^\beta\cap(H_\beta/F_\alpha)$, in $W_\beta[F_\alpha]$
there is a $T_\beta$-master for all $L_j^\beta$ below $p$ in this
quotient. Use the presentation of a quotient by conditions whose
projections belong to the given generic.

At $\beta=\gamma+1$ work in $W_\gamma[F_\alpha]$. Take a tower
master through $\gamma$, using the trivial step for $\alpha=\gamma$.
In its extension apply the one-step tower result to $R(T_\gamma)$
starting with the interpreted last coordinate. The tower is available
there by masterhood. The usual two-step composition gives the
master. Explicitly, a dense set from a model restricts over a model
generic prefix to a dense set in the quotient inside the lifted
model. Meeting its model part therefore meets the original model
part. Both orders preserve ccc of $T_\gamma$, the second by the
singleton result and the preservation argument below. Now transfer
through the last ccc step to $W_\beta[F_\alpha]$. This uses that
$p$ is an old condition in the earlier model, by the unchanged
intersections.

At a limit $\beta$ induct also on the tower length for all starting
cuts. We give first the case of one model $L$.

### One model, countable cofinality

Choose $\eta_0=\alpha<\eta_1<\cdots$ in $L$ cofinal in $\beta$.
At $\eta_n$ maintain a Boolean prefix $q_n$ in the current completion
of $H_{\eta_n}/F_\alpha$, a master for $L^\beta$, and a name for
a residual condition $p_n$ in
$$
 L^\beta[F_{\eta_n}]\cap(H_\beta/F_{\eta_n}).
$$
Start with the unit prefix and $p$. List all model dense sets of
$(H_\beta/F_\alpha)\times T_\beta$ paired with all possible pattern
restrictions to the model coordinates. Include ordinary dense sets.

Take a prefix generic through $q_n$. For the next task $(E,t)$,
restrict $E$ to the quotient over this prefix generic. This is
dense there times $T_\beta$, by projection, and also internally
in the lifted model. In fact for a given tail condition the
projections of refinements from a dense set are predense below
its projection. The prefix preserves ccc of $T_\beta$ by transfer,
so $t$ gives a $T_\beta$-generic over the lifted model. Projecting
the dense task below $p_n$ to $T_\beta$ in that model gives a pair
$(p',v)\in E\cap L^\beta$ with $v\subseteq t$, $p'\le p_n$ and
prefix in the generic. Refine $p'$ there to $p_{n+1}$ with literal
projection $d$ at $\eta_{n+1}$. We may use the original order for
the refinements, by the lifting property of the projections.

The condition $d$ lies in
$L^{\eta_{n+1}}[F_{\eta_n}]$. This follows by commuting the lifts
and taking the unchanged intersection with $H_{\eta_{n+1}}$.
Apply the outer induction at $\eta_{n+1}$ over
$W_{\eta_n}[F_{\eta_n}]$ to the lift of $L^{\eta_n}[F_{\eta_n}]$
and $d$. This gives a master in $H_{\eta_{n+1}}/F_{\eta_n}$
which transfers to the whole ccc tail. Mix these choices over the
prefix to get $q_{n+1}$ projecting exactly to $q_n$. The new
residual condition now has projection in the next generic, as
required.

Fuse by the thread rule. This forces all the chosen residual
conditions into the generic. Indeed on fixing an earlier choice,
all subsequent projections lie below the projections of that
condition since the residual conditions descend and their current
projections are imposed. This is the coordinatewise order of
threads, and the quotient version follows by lifting the names
to the ground thread. The selected pairs meet every product
requirement, since the corresponding $v$ is contained in $t$.

### One model, uncountable cofinality

Now put $\sigma=\sup(L\cap\beta)<\beta$ and take the cuts cofinal
in $\sigma$. The final thread must be made in $W_\sigma[F_\alpha]$.
Here and at later uses we need the following boundedness observation.

Use the direct presentation of $H_\beta$. The model conditions are
represented at cuts $\rho\in L\cap\beta$ by conditions of
$H_\rho\cap L^\rho$. For a model name of a dense set and a name in
the model for any such representative, paired if necessary with an
old model $T_\beta$ condition, membership is decided by a countable
antichain of the ccc tail. Choose that antichain in the model with
bounded conditions. Its supports are bounded in $\beta$ by an ordinal
in the model, by uncountable cofinality. Thus all the model lists
of representatives and dense traces are available in
$W_\sigma[F_\alpha]$. One can use all the names for representatives
at their own indicated cuts and include the tests of validity there.
Membership in a quotient by $F_{\eta_n}$, projections and order
between these representatives use only the indicated earlier orders.
The observation works after passing to an intermediate $F_{\eta_n}$
as well, by first commuting the lifts and applying the same argument
to the remaining ccc tail.

Maintain prefix masterhood on passage to the full tail. Given a
prefix generic at $\eta_n$, finding $p',v,p_{n+1},d$ as above is
now an existential assertion about the bounded data. To see it holds,
pass to the remaining ccc tail, apply the dense-set argument there,
and return. All witnesses are members of the available lists and
the tests are unchanged. The factors commute, so this works over
every prefix generic. The master below $d$ can again be taken in
$W_{\eta_{n+1}}[F_{\eta_n}]$ and transfers to the full tail.
Hence we can mix in $W_\sigma[F_\alpha]$. The fusion gives a
condition of $H_\sigma/F_\alpha$, used in $H_\beta/F_\alpha$.
It forces the desired memberships since all selected witnesses
are at earlier cuts.

### Longer towers

For a successor tower length greater than one, by elementarity
take a master for the preceding tower in the last lifted model,
then apply the singleton result to the last model. The earlier
lifted sequence belongs to that model. The statement that a
condition is a master is expressed by predensity of the indicated
dense traces.

For a limit length choose $\lambda_n$ cofinal in $\lambda$ starting
at zero. At countable cofinality of $\beta$ take $\eta_n$ as before
in the first model. Otherwise put
$$
 \sigma=\sup\bigcup_{j<\lambda}(L_j\cap\beta)
$$
and choose $\eta_0=\alpha$ and $\eta_{n+1}\in L_{\lambda_{n+1}}\cap\beta$
above $\eta_n$ and all cuts in $L_j\cap\beta$ for $j<\lambda_{n+1}$.
This is possible by the tower condition and uncountable cofinality,
and the cuts are cofinal in $\sigma$.

At $\eta_n$ require the prefix $q_n$ to be master after transfer
for all $j\ge\lambda_n$ and the residual $p_n$ to belong to
$L_{\lambda_n}^\beta[F_{\eta_n}]$. In $W_\beta[F_{\eta_n}]$
the remaining models are the ccc lifts of
$L_j^{\eta_n}[F_{\eta_n}]$. By the inner induction starting at
$\eta_n$ take a quotient $T_\beta$-master $p'$ below $p_n$ for
the interval $\lambda_n\le j<\lambda_{n+1}$. By elementarity take
it in $L_{\lambda_{n+1}}^\beta[F_{\eta_n}]$. In the countable
cofinality case refine there to $p_{n+1}$ with literal projection
$d$ at $\eta_{n+1}$. Apply the outer induction to $d$ for all
remaining models from $\lambda_{n+1}$ on, then transfer and mix.

For uncountable cofinality use the boundedness observation. Every
dense trace for this interval in the quotient, including product
traces, is on $H_{\eta_{n+1}}/F_{\eta_n}$ and $T_\beta$. Even if
$p'$ has later support, its Boolean projection still forces those
same predensities. Indeed each required join is in the earlier
regular subalgebra, so bounds the least Boolean cover too. Apply
the same argument with a fixed pattern in the product. In the
next model take a literal $d$ below this projection. It is enough
to choose $d$ with these predensities and below the initial $p$
at the first step. The initial condition already has a representative
before $\eta_1$. Use the unit residual thereafter.

Such a $d$ can be chosen already in $W_\sigma[F_{\eta_n}]$.
After commuting lifts use the boundedness observation for all
the interval models with their unchanged intersections with
$\beta$. Predensity below $d$ or $(d,t)$ uses just the indicated
orders and the available traces. The possible $d$ belong to the
next model at $\eta_{n+1}$, so they too are available. Thus one
can return from the full tail as in the singleton proof, apply
the outer induction to $d$, and mix in $W_\sigma[F_\alpha]$.

The fused condition is master for each interval. In the countable
cofinality case this follows from the descending residuals as
before. In the other case we have directly imposed the projected
predensities. In both cases combine with the prefix master for
those models by the two-step argument with $T_\beta$ last. This
finishes the tower induction.

### Preservation of the pattern order

Singleton masters starting at $\alpha=0$ suffice to preserve ccc
of $T_\beta$. Indeed, given a name for a maximal antichain and a
condition, take a model in $W$ containing ccc names for these
objects, and a $T_\beta$-master below the condition. Every pattern
can be extended over a cover of the model coordinates. The product
master assertion then ensures compatibility with some member of
the interpreted antichain in the lifted model. To see this use the
product dense set of pairs deciding such a member and refining it
on the pattern coordinate. Thus the antichain is countable. This
argument also proves the one-step preservation used above. By
factoring, preservation holds for the corresponding quotients too.

## Deciding a trace without adding countable sequences

Meeting dense sets does not by itself give a single possible value
of a real name. We now arrange that the entire generic trace on one
model is fixed. The auxiliary tower allows the choice at a successor
to work over all the still possible earlier generics.

Use a countable model $M$ in $W$, all interval endpoints in $M$,
and its lifts $M^\eta$ to $W_\eta$. Put
$$
 l(\beta)=\omega^{\operatorname{otp}(M\cap\beta)+1}.
$$
Take a tower $(N_j)_{j<l(\beta)}$ in $W$ with $M$ an element of
$N_0$. Use superscripts on this tower for ccc lifts as well. For
a generic trace $g$ on $H_\eta\cap M^\eta$ define $A_\eta(g,I)$
in the completion of $H_\eta$ in $W_\eta$ to assert that the
trace is exactly $g$ and the generic is master-generic for the
models $N_j^\eta$, $j\in I$, meaning that it meets their model
parts of all dense sets. We allow $I=\varnothing$. By transfer
these events have the same meaning in later ccc lifts of the models.

Our assertion at $\beta$ is the following. Suppose $\alpha\le\beta$,
$g_\alpha$ is an $M^\alpha$-generic trace belonging to $N_0^\alpha$,
and
$$
 A=A_\alpha(g_\alpha,[0,l(\beta)))>0.
$$
Suppose $p\in H_\beta\cap M^\beta$ has projection to $H_\alpha$
above a member of $g_\alpha$. Then we can find an $M^\beta$-generic
trace $g_\beta$ containing $p$ such that
$$
 \tag{12}
 \pi_\alpha^\beta A_\beta(g_\beta,\varnothing)\ \ge\ A.
$$
Thus over *each* earlier generic through $A$ the proposed trace can
be enforced by a condition in the quotient. All these assertions
are about the indicated models, orders and Boolean values, so
successful traces can be selected by elementarity when the data
are in a larger model. At $\alpha=\beta$ the assertion is immediate.

### Passing to the next cut

Assume the assertion at all smaller cuts. Suppose at $\eta$ the
remaining tower interval is $[r,l(\beta))$, the current trace $g_\eta$
belongs to $N_r^\eta$, and the corresponding event is positive.
For a step to $\zeta<\beta$ in $M$ with $\eta<\zeta$, use a tower
interval $[r,s)$ of length $l(\zeta)$ and apply (12) there, with
the desired model condition at $\zeta$. Select the resulting
$g_\zeta$ in $N_s^\zeta$ by elementarity. The earlier tower
interval is an element of that model, as are the starting trace
and the other data. In fact we obtain
$$
 \tag{13}
 \pi_\eta^\zeta A_\zeta(g_\zeta,[s,l(\beta)))\ \ge\
 A_\eta(g_\eta,[r,l(\beta))).
$$
Indeed for a generic through the right side, in $W_\zeta[F_\eta]$
some quotient condition realizes $g_\zeta$ by (12). Such a
condition can be found in $N_s^\zeta[F_\eta]$ since $M^\zeta$
and $g_\zeta$ are there and the earlier generic meets the model
dense sets. The remaining models are exactly the ccc lifts of
$N_j^\eta[F_\eta]$ by the real and discrete tail. The tower
assertion for the quotient from $\eta$ to $\zeta$ allows us to
strengthen to a master for all of them. This proves (13).

Any finite sum of lengths $l(\zeta)$ for $\zeta\in M\cap\beta$
is less than $l(\beta)$, with room for finitely many more models.
A countable succession of these steps therefore fits.

### A successor cut

At $\beta=\gamma+1$ work first in $W_\gamma$, where $H_\beta$
is the two-step order. Write $p=(d,\dot r)$ in $M^\gamma$.
Obtain $g_\gamma$ containing $d$ by (13), with $s=l(\gamma)$,
or use $s=0$ and the given trace for $\alpha=\gamma$.

Consider all generics $F_\gamma$ through the resulting event with
the remaining tower. For every such generic,
$$
 k=F_\gamma\cap N_s^\gamma\ \in\ N_{s+1}^\gamma.
$$
Indeed $k\in N_{s+1}^\gamma[F_\gamma]$ since $N_s^\gamma$ belongs
to that model. The trace $k$ is old by the absence of new countable
sequences at $\gamma$, and the intersection with the old universe
is unchanged. Thus there are only countably many possibilities.

The collapse of $M^\gamma[F_\gamma]$ is determined by $g_\gamma$.
The larger collapse of $N_s^\gamma[F_\gamma]$ and the embedding
of the inner one in it are determined by $k$. Atomic relations
between names from a model are decided by the dense sets of that
model and its trace. In particular these are precisely the pictures
required in [the uniform one-step lemma](promises.md#a-uniform-trace-for-one-model).
The old pattern coordinates in each picture are identified by
the unchanged intersections with the ordinals. Apply that lemma
to $\dot r$ to obtain one trace at $R(T_\gamma)$. Combined with
$g_\gamma$ it gives a single trace for $H_\beta$, since membership
of a pair from the model is decided by the first trace and the
inner interpretation of its second name. It is generic by two-step
composition and has a quotient lower bound over every indicated
earlier generic. This proves (12) by composing projections.
Transfer through the ccc step to $W_\beta$ gives the same conclusion.

### A limit cut

Put $\sigma=\sup(M\cap\beta)$ and take $\eta_n\in M$ increasing
cofinally to $\sigma$, starting at $\alpha$. Use the direct
presentation when $\sigma<\beta$. Put $r_0=0$ and
$r_{n+1}=r_n+l(\eta_{n+1})$. We choose model conditions $p_n$
descending from $p_0=p$ in $H_\beta$, meeting successively all
dense sets of the model, and traces $g_n$ at $\eta_n$ starting
from $g_\alpha$. Maintain
$$
 g_n\in N_{r_n}^{\eta_n},\qquad
 A_n=A_{\eta_n}(g_n,[r_n,l(\beta)))>0,\qquad
 \pi_{\eta_n}^{\eta_{n+1}}A_{n+1}\ge A_n,
$$
and require that the projection of $p_n$ to $\eta_n$ be above
some member of $g_n$.

Given $A_n$, take a generic through it to see that the model
quotient has a refinement of $p_n$ meeting the next dense set,
with projection into that prefix generic, and with literal projection
$d$ at $\eta_{n+1}$. Use the downward closure of the dense set
with a witness above the chosen refinement. The chosen refinement
belongs to $M^\beta$ by masterhood at the prefix. Membership of
its earlier projection is witnessed by a member of $g_n$, using
the model dense set for that projection. Thus we can choose such
a $p_{n+1}$ in $W_\beta$ itself. If $\sigma<\beta$, choose it
already in $W_\sigma$ by the boundedness observation above. In
either case $d\in M^{\eta_{n+1}}$. Apply (13) to $d$ to obtain
$g_{n+1}$ with the desired properties. Although the tower extends
beyond the individual cuts, the events and choices for this step
use only lifts through $\eta_{n+1}$, available in $W_\sigma$.

In $W_\sigma$ form the thread given at these cuts by
$$
 b_0=A_0,\qquad
 b_{n+1}=A_{n+1}\wedge e_{\eta_n}^{\eta_{n+1}}(b_n).
$$
The inequalities give exactly the required projections. This
condition of $H_\sigma$, used in $H_\beta$, lies below every
$p_n$. Each sufficiently late $b_m$ is below the projection of
$p_m$ and therefore that of $p_n$. If $\sigma<\beta$ all these
conditions have representatives before $\sigma$. Their dense
requirements determine a unique generic trace, forced by the
thread whose projection at $\alpha$ is $A$. This proves (12).

Finally at $\alpha=0$ the hypothesis of (12) is automatic. For any
condition and name of a countable sequence of ordinals in $W_\beta$
take $M$ in $W$ containing ccc names for both and take a tower
as indicated. The conclusion gives a condition deciding the entire
trace on $M^\beta$, hence the given sequence by the model dense
sets deciding each individual ordinal. So $H_\beta$ adds no
countable sequences of ordinals. This completes the preservation
part of the induction.


This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
