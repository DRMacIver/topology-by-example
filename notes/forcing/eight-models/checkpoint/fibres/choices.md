# Borel choice on a positive cone

Work with a configuration domain S, its test algebra B and a fixed test Y
in B. A letter ranges over Y. Requests, meets, arity and admissibility
have their usual definitions. The alphabet enters only when a request is
weakened, an admissible meet is witnessed, or a finite cover is used to
extend decisions. In particular these arguments do not enumerate the
letters. Use a predicate P on arbitrary predicates of letters, tested
uniformly on binary configuration tests. Require that the internal sets
positive for P are collected in the model. Keep ω as the default
alphabet for ordinary, Q-set and sign guides.

To decide one test E(z,l), use bounded-arity choices for its instances at
each finite arity. All previously installed requests remain in force. Code
a decision by a test v and a strengthened scheme implying E(z,l) iff
z belongs to v at every parameter z of the prescribed arity. Such tests
are dense by the existing acceptance criterion. The recursion uses CH
to schedule all codes of tests. At a countable limit tag the schemes
with distinct natural numbers and take the union, using dummy requests for
unused tags. These tags concern the requests only. At any such stage,
coding and decoding a row on letters is exact because Y is a subset of S.
The chain's initial request and all decisions are thus retained.

Choose one deciding scheme per arity from this chain inside the model.
The countable collection has a common refinement b. For any z, some
request of b implies either E(z,l) or its negation. Define the answer to
be whether a request implies E(z,l) on Y. This is a test by projection
and complementation in the configuration algebra, since Y is a test.
This gives simultaneous Borel decisions at every finite arity.

For a fixed positive Y in the Borel algebra of X^n, take P(R) to mean
positivity of the intersection of Y with R. A witness exists by taking
the empty excluded set. The union of two countable exclusions is a common
exclusion, giving the binary cover law. The collection of internally
positive subsets of Y is definable by quantifying over the countable
subsets of X. A binary configuration test restricted to any parameters
and an n-tuple is jointly Borel by reindexing and pairing the charts.
The fibre calculus therefore gives the required parameter test on each
chart. Conversely the graph of a jointly Borel relation on two tuple
powers is a configuration test. Project over the concatenated tuple and
test equality to the desired pair. This supplies the initial scheme by
using the positive family from BorelPair.positive_requests, treating any
configuration outside its active domain as an unrestricted request.

For a finished chain keep the internal subsets of Y containing a request.
These supersets are positive and agree with the answers on every test of
the algebra. Unlike the countable case one cannot assume that all internal
subsets of Y are tests. Decisions are required only for tests. Restrict
the generated family to the Borel sets when taking the quotient filter.
The countable intersection law for the ideal enters separately in the
eventual-list argument.

More precisely keep only those tests included in Y and containing a
request. A predicate is large for this smaller family exactly when it
contains a request, since the row of a coded scheme restricted to Y is
itself a test. Consequently measurable limits and all installed tasks
carry over. Decisions on a test are made at arity zero. If two selected
tests have an unselected intersection, the relative complement must be
selected. Three requests then have empty intersection, contradicting
positivity. This proves closure under intersections and gives an
ultrafilter on the test algebra restricted to Y. Every selected test
is positive. This use of the three-request property also shows that
no quotient beyond tests has to be coded.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
