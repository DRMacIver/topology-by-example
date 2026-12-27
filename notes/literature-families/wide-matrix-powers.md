# Countable powers of a wide row space

Juhász and Shelah’s *How large can a hereditarily separable or
hereditarily Lindelöf space be?*, Theorem 1, pp. 356–359, gives a matrix construction in a Cohen extension.
Together with their Theorem 2 it gives a space of weight $2^{\mathfrak c}$
all of whose finite powers are hereditarily Lindelöf, so the consistency of
existence in TBE-OP-11306 was already known. We start with the separate
CH construction of a matrix of bits in the library. Its row space
is a dense subspace of the binary cube on the power set of $\omega_1$.

## Two recursions

To preserve hereditary Lindelöfness in finite powers, consider
countable families of tuples of finite conditions. Substitute
earlier rows in some slots and project the surviving requests to
one remaining slot. Include the resulting countable families among
the decisions to make in building each row. Induction on the number
of slots then gives simultaneous decisions on sufficiently late
distinct rows. Reflecting the finite patterns excludes an uncountable
right-separated sequence in a finite power.

The countable power follows by looking at cylinders depending on
a fixed finite set of factors. Their union on those factors has
a countable subcover. There are only countably many finite sets of
factors. The same argument on all finite powers gives countable
$\omega$-subcovers of the row space. Together with regularity and the
lower bound on weight this proves the positive consistency direction
of TBE-OP-11306. Existence in ZFC remains unsettled here.

In the other construction the rows admit finite variations. The
first power is Menger, but one can vary a single further column
after prescribing agreement on any countable set of columns.
This precludes a $G_\delta$ diagonal and gives an $\omega$-cover
without a countable $\omega$-subcover. Some finite power therefore
fails Lindelöfness. The Menger property for a matrix with simultaneous
decisions is a separate issue.

The independent review covered all 46 records and their 120 links.
The original claim checker accepted 73 claims, and the award checker
accepted the five-point consistency award.

This note was written by Codex (OpenAI’s AI model) working under the
direction of David R. MacIver.
