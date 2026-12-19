On the real line, fixing $0$ still leaves a surprising amount of freedom.
If you want to send $2$ to $-7$, multiply by $-7/2$. This works in spite
of a very visible obstacle. The point you promised to fix cuts the line
in two, and you want to cross from one side to the other.

How much of this picture can you recover from the existence of a cut
point alone?

### Counting where a space branches

Suppose $X$ is connected, Polish and homogeneous, with a cut point. Thus it has a complete
metric and a countable dense set, and a homeomorphism can move any point
to any other. Since deleting one point disconnects $X$, deleting any
point does.

Imagine that at a point $p$ you can divide the rest of $X$ into three
disjoint nonempty open pieces. Pick one point of the dense set in
each piece, in order. Those three points determine $p$.

Indeed, suppose a different $q$ gives the same triple. At least one
of the three positions has a piece at $p$ missing $q$ and a piece at
$q$ missing $p$. Intersect these two pieces. The intersection is open.
Adjoining the corresponding cut point to each piece makes both pieces
closed without changing their intersection. So the intersection is also
closed. It contains one of the three chosen points and omits $p$, which
is impossible in a connected space.

Only countably many points could branch this way. By homogeneity that
would have to be all of them, yet a connected metric space with two
distinct points is uncountable. Every puncture therefore has just two
connected sides. The paper shows how to label them consistently as left
and right. The resulting order looks exactly like the real line.

### A continuous bijection still leaves a question

Call the coordinate supplied by the order $f$. We know that pulling
an open interval back along $f$ gives an open set. We need the reverse
direction. Could $X$ have extra open sets that the coordinate misses?

The useful fact about $f$ is that every homeomorphism of $X$ still
acts by a homeomorphism in the real coordinate. Open rays are the
two sides of punctures, so a homeomorphism has to take rays to rays.

Start with just one connected subset containing two points and
parametrised continuously by a Polish space. Its real coordinates
contain an interval. Baire category gives a point where the image
of every open neighbourhood fills some neighbourhood of the
coordinate up to a meagre set. The homeomorphisms carry this
conclusion to every point.

Now shrink an open neighbourhood to a smaller one whose closure
lies inside it. The near coverage from the smaller neighbourhood
cannot overlap the near coverage from outside its closure. Two
disjoint sets cannot both be comeagre on a common open interval.
This turns near coverage into actual coverage and gives a
homeomorphism with the real line.

### Moving a second point

A separable space is countable dense homogeneous if a homeomorphism
can carry any countable dense subset onto any other. For these spaces
there is a way to keep finitely many points fixed and still move one
point to any other in a connected set missing the fixed points.
In a connected countable dense homogeneous space this settles our
question whenever the puncture stays connected. If the puncture is
disconnected and the space is Polish, we can
first use the same result with no points fixed to get homogeneity.
The line theorem then supplies the missing reflection.

This answers the question of *Topology by Example* TBE-OP-4917 (new)
about interchanging two points. In fact we can match any two ordered
pairs of distinct points in a connected Polish countable dense
homogeneous space. For disconnected Polish countable dense homogeneous
spaces there is a precise test. Each entry must be movable to its
proposed destination on its own, and the two entries must agree
before and after the move
on whether they belong to one component.

Jan van Mill asked in Question 6.4 of *On countable dense and
n-homogeneity* whether there is a connected separable metrizable
countable dense homogeneous space where matching ordered pairs fails
(TBE-OP-2655). The result here rules out every continuous image of
a Polish space. A counterexample would have a continuous bijection to
the line sending **every** continuous image of a Polish space inside
it to a meagre set of real numbers.
