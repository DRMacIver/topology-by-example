"""Reading order and overlapping selections for the catalogue's implication diagrams.

These are editorial selections of property IDs only. The graph supplies every arrow.
"""

TOPICS = [
    ("separation", "Separation axioms", """
        tychonoff-space completely-regular regular-hausdorff regular functionally-hausdorff urysohn t2
        t1 t-half t0 r1 r0 semi-hausdorff t-d semiregular
    """),
    ("dense-sets", "Dense sets and isolated points", """
        discrete door submaximal nodec t-half t-d t1 scattered dense-isolated-points
        finite-cantor-bendixson-rank baire has-isolated-point resolvable empty-space-property
    """),
    ("normality", "Normality", """
        perfectly-normal-t1 perfectly-normal completely-normal-hausdorff completely-normal
        normal-hausdorff normal pseudonormal shrinking dowker t2 t1
    """),
    ("shrinking", "Shrinking covers and countable refinements", """
        perfectly-normal go-space proximal shrinking monotonically-normal countably-compact
        countably-paracompact countably-metacompact strongly-collectionwise-normal gdelta-space normal
    """),
    ("collectionwise", "Collectionwise separation", """
        metrizable monotonically-normal hereditarily-collectionwise-normal
        strongly-collectionwise-normal collectionwise-normal collectionwise-hausdorff completely-normal
        normal fully-normal fully-t4 paracompact t1 discrete
    """),
    ("hausdorff", "Weaker Hausdorff conditions", """
        t2 kc-square kc-space strongly-kc weak-hausdorff unique-sequential-limits k1-hausdorff
        k2-hausdorff t1 countable-sets-closed closed-retracts locally-hausdorff
        hereditarily-realcompact realcompact
    """),
    ("closed-sets", "Closed countable sets and sequences", """
        countable-sets-closed strongly-kc anticompact sequentially-discrete unique-sequential-limits
        locally-finite kc-space t1
    """),
    ("compactness", "Compactness", """
        compact omega-bounded countably-compact sequentially-compact pseudocompact limit-point-compact
        countable-extent sigma-compact lindelof hemicompact
    """),
    ("closure-covers", "Covering by closures", """
        compact h-closed quasi-h-closed feebly-compact pseudocompact countably-compact
        almost-lindelof weakly-lindelof lindelof t2 regular quasi-regular baire
    """),
    ("countable-type", "Compact sets of countable character", """
        compact weakly-locally-compact countable-type first-countable pointwise-countable-type
        has-compact-set-of-countable-character cech-complete metrizable
        hemicompact empty-space-property
    """),
    ("sequence-compactness", "Sequences and choices from open sets", """
        compact omega-bounded sequentially-compact totally-countably-compact
        compact-bounded weakly-compact-bounded countably-compact countably-pracompact
        selectively-sequentially-pseudocompact
        selectively-pseudocompact sequentially-pseudocompact feebly-compact pseudocompact
        k1-space
    """),
    ("local-compactness", "Local compactness", """
        compact locally-compact locally-relatively-compact weakly-locally-compact core-compact
        sigma-locally-compact sigma-compact compact-open-basis c-space b-space k1-space scott
        ordinal-space
    """),
    ("compact-classes", "Classes of compact spaces", """
        eberlein-compact corson-compact dyadic continuum-space stonean stone-space spectral compact t2
        connected extremally-disconnected totally-disconnected countable-chain-condition hyperconnected
    """),
    ("covers", "Refinements of covers", """
        compact hereditarily-paracompact ultraparacompact strongly-paracompact paracompact
        subparacompact submetacompact countably-paracompact countably-metacompact metacompact
        para-lindelof meta-lindelof lindelof
    """),
    ("metric-covers", "Covering properties of generalized metric spaces", """
        pseudometrizable perfectly-normal hereditarily-paracompact developable semimetrizable
        gdelta-space subparacompact countably-metacompact sigma-locally-finite-base meta-lindelof
        sigma-locally-finite-network
    """),
    ("neighbourhood-assignments", "Neighbourhood assignments and D-spaces", """
        van-douwen-d-space finite-cantor-bendixson-rank scattered door symmetrizable semimetrizable t1
        t-d almost-discrete
    """),
    ("star-covers", "Stars of open covers", """
        compact countably-compact quasi-h-closed feebly-compact pseudocompact
        strongly-star-compact star-compact strongly-star-lindelof star-lindelof
        weakly-lindelof lindelof countable-extent countable-spread separable
    """),
    ("lindelof-products", "Lindelöf products and powers", """
        compact sigma-compact alster productively-lindelof powerfully-lindelof lindelof-sigma
        omega-lindelof lindelof-square lindelof hurewicz omega-hurewicz menger
    """),
    ("lindelof", "Lindelöfness and separability", """
        second-countable countable-network hereditarily-separable hereditarily-lindelof
        countable-spread countable-extent separable lindelof countable-chain-condition weakly-lindelof
        countable-pi-weight countable countable-tightness
    """),
    ("countability", "Countability and dispersion sets", """
        countable-endomorphisms countable countably-infinite has-countable-dispersion-set
        locally-countable locally-finite countable-tightness countable-spread hereditarily-connected
        almost-discrete finite hereditarily-separable
    """),
    ("local-countability", "Countability on neighbourhoods", """
        locally-countable locally-second-countable locally-countable-k-network
        locally-countable-network locally-separable locally-ccc locally-lindelof
        locally-sigma-compact weakly-locally-compact locally-pseudometrizable
        first-countable second-countable countable-k-network countable-network
        separable countable-chain-condition sigma-compact lindelof weakly-lindelof
    """),
    ("basis-multiplicity", "Multiplicity of bases", """
        second-countable locally-countable-base locally-finite-base
        point-countable-base point-finite-base sigma-discrete-base sigma-disjoint-base
        sigma-point-finite-base sigma-locally-finite-base sigma-locally-countable-base
        locally-second-countable first-countable pseudometrizable
    """),
    ("networks", "Bases and networks", """
        second-countable countable-k-network countable-network sigma-locally-finite-base
        sigma-locally-finite-k-network sigma-locally-finite-network aleph-zero-space aleph-space cosmic
        sigma-space regular-hausdorff sigma-locally-finite-pi-base countable-pi-weight
    """),
    ("sequences", "Sequences and tightness", """
        first-countable w-space strictly-frechet-urysohn strongly-frechet-urysohn frechet-urysohn
        weakly-first-countable sequential countable-tightness
        well-based radial pseudoradial countable-pi-character countable-pi-weight second-countable
    """),
    ("alpha", "Convergence of sequences", """
        first-countable w-space alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4 well-based p-space
        strictly-frechet-urysohn strongly-frechet-urysohn frechet-urysohn
        locally-orderable go-space ordinal-space
    """),
    ("k-spaces", "Compactly generated spaces", """
        compact k-omega-3-space k-omega-1-space k3-space k2-space k1-space sequential cgwh
        weak-hausdorff k1-hausdorff cech-complete t1 spectral normal-hausdorff hemicompact kc-space
    """),
    ("metrics", "Metrizability", """
        ultrametrizable metrizable pseudometrizable locally-metrizable locally-pseudometrizable
        moore-space developable semimetrizable symmetrizable first-countable weakly-first-countable
        sigma-locally-finite-base locally-hausdorff regular-hausdorff
    """),
    ("diagonal", "Diagonals and submetrizability", """
        metrizable separable-compression submetrizable functionally-hausdorff urysohn t2
        gdelta-diagonal gdelta-points t1 strongly-kc kc-space gdelta-space r0
    """),
    ("volterra", "Dense intersections", """
        p-space almost-p-space volterra weakly-volterra baire second-category
        sigma-locally-finite-pi-base countable-pi-weight
        dense-isolated-points countable-sets-closed gdelta-points has-isolated-point resolvable
    """),
    ("completeness", "Completeness and category", """
        polish completely-metrizable metrizable separable cech-complete tychonoff-space
        hereditarily-realcompact realcompact dieudonne-complete completely-regular strongly-choquet
        baire scattered has-isolated-point second-category
    """),
    ("connectedness", "Connectedness", """
        arc-connected injectively-path-connected unique-path-class path-connected sigma-connected
        has-dispersion-point biconnected connected continuum-space fixed-point-property cut-point-space
        has-cut-point strongly-connected
    """),
    ("special-points", "Generic and focal points", """
        has-generic-point has-focal-point separable compact contractible h-space strongly-choquet
        locally-contractible ultraparacompact indiscrete hyperconnected ultraconnected
    """),
    ("local-connectedness", "Local connectedness", """
        locally-arc-connected locally-injectively-path-connected locally-path-connected locally-connected
        open-components open-path-components connected-quasicomponents connected path-connected
        weakly-locally-simply-connected t1 discrete arc-connected
    """),
    ("extremes", "Hyperconnectedness and ultraconnectedness", """
        indiscrete has-generic-point has-focal-point hereditarily-connected hyperconnected
        ultraconnected strongly-connected connected locally-connected path-connected
        extremally-disconnected pseudocompact
    """),
    ("hereditary-connectedness", "Hereditarily connected spaces", """
        hereditarily-connected c-space well-based countable-spread hereditarily-collectionwise-normal
        locally-contractible basically-disconnected ultraconnected limit-point-compact
        strongly-collectionwise-normal dim-at-most-one
    """),
    ("disconnection", "Disconnectedness", """
        discrete totally-separated totally-disconnected punctiform totally-path-disconnected
        sequentially-discrete has-countable-dispersion-set has-dispersion-point zero-dimensional
        connected-quasicomponents functionally-hausdorff stone-space t1 indiscrete completely-regular
    """),
    ("clopen", "Clopen sets and function spaces", """
        discrete hyperconnected extremally-disconnected basically-disconnected p-space
        cozero-complemented zero-set-f-space f-space perfectly-normal strongly-connected
        strongly-zero-dimensional ordinal-space rothberger cardinality-less-than-c door
    """),
    ("dimension", "Dimension", """
        discrete ultrametrizable ultranormal strongly-zero-dimensional zero-dimensional
        countable-dimensional finite-dimensional dim-at-most-one weakly-infinite-dimensional normal
        finite-cantor-bendixson-rank countable cw-complex go-space
    """),
    ("order", "Ordered spaces", """
        ordinal-space complete-linearly-orderable linearly-orderable go-space locally-orderable t2
        locally-hausdorff scattered radial well-based embeddable-in-real-line ultrametrizable
        locally-half-line countable-extent compact h-space
    """),
    ("order-separation", "Order and separation by open sets", """
        ordinal-space linearly-orderable go-space monotonically-normal strongly-collectionwise-normal
        shrinking ultranormal connected-quasicomponents ultraparacompact ultrametrizable normal
    """),
    ("sobriety", "Sobriety and coherence", """
        spectral sober well-filtered quasi-sober locally-hausdorff t2 t0 d-space kc-space coherent
        anticompact compact-open-basis noetherian
    """),
    ("coherence", "Coherence and well-filteredness", """
        well-filtered biconnected door punctiform totally-disconnected sober coherent r1
        completely-normal quasi-sober locally-pseudometrizable r0
    """),
    ("alexandrov", "Alexandrov and Scott spaces", """
        scott locally-path-connected basically-disconnected k1-space alexandrov first-countable b-space
        p-space c-space locally-finite artinian partition-topology
    """),
    ("finite", "Finiteness conditions", """
        finite finitely-many-open-sets noetherian artinian locally-finite locally-countable alexandrov
        compact has-cofinite-topology scott second-countable toronto indiscrete discrete
    """),
    ("open-families", "Counting open, regular open and clopen sets", """
        finitely-many-open-sets countably-many-open-sets countably-many-regular-open-sets
        countably-many-clopen-sets no-infinite-discrete-subspace hyperconnected connected
        noetherian artinian countable-spread countable-chain-condition quasi-h-closed
        partition-topology quasi-regular zero-dimensional second-countable
    """),
    ("chain-conditions", "Ascending and descending chains of open sets", """
        finitely-many-open-sets noetherian artinian hereditarily-lindelof hereditarily-paracompact
        locally-connected sequentially-compact hereditarily-separable limit-point-compact pseudocompact
        quasi-sober basically-disconnected compact
    """),
    ("local-finiteness", "Finiteness, dimension and category", """
        finite locally-finite finitely-many-open-sets artinian finite-dimensional countable-dimensional
        quasi-sober sigma-locally-finite-k-network strongly-choquet baire discrete
        completely-metrizable
    """),
    ("special", "Discrete and indiscrete spaces", """
        subsingleton discrete indiscrete partition-topology alexandrov almost-discrete door
        pseudometrizable toronto has-cofinite-topology scattered
    """),
    ("cofinite", "Cofinite and almost discrete spaces", """
        has-cofinite-topology almost-discrete discrete hereditarily-separable symmetrizable w-space
        h-space completely-normal hereditarily-paracompact ultraparacompact partition-topology toronto
    """),
    ("small-spaces", "Spaces with at most one point", """
        subsingleton empty-space-property finite rigid uniquely-homogeneous biconnected injectively-path-connected
        unique-path-class locally-one-euclidean discrete indiscrete
    """),
    ("cardinality", "Cardinality and density", """
        countably-infinite countable cardinality-aleph-one cardinality-less-than-c cardinality-c
        cardinality-at-most-c cardinality-less-than-2-to-c cardinality-at-most-2-to-c below-measurable
        density-at-most-c weight-at-most-c separable separable-compression cardinality-2-to-c
        countable-network
    """),
    ("points", "Cardinality, closed points and cut points", """
        at-least-four-points at-least-three-points has-cut-point cut-point-space connected
        has-closed-point closed-discrete-continuum fixed-point-property t-d t0 d-space t1
    """),
    ("selection", "Menger and Rothberger properties", """
        countable sigma-compact markov-rothberger markov-menger 2-markov-menger strategically-menger
        strategically-rothberger menger rothberger lindelof finitely-many-open-sets has-focal-point
        noetherian omega-menger omega-rothberger
    """),
    ("selection-powers", "Finite powers and the Gerlits–Nagy properties", """
        sigma-compact hurewicz omega-hurewicz menger omega-menger omega-lindelof
        gamma-space delta-space omega-choose-groupable rothberger omega-rothberger functionally-countable
        strategically-rothberger countable
    """),
    ("projective", "Separable metrizable images", """
        countable functionally-countable strongly-connected pseudocompact
        gamma-space projectively-gamma projectively-rothberger projectively-hurewicz
        projectively-sigma-compact projectively-menger
        sigma-compact hurewicz menger rothberger lindelof
    """),
    ("selection-variants", "Selection principles for k-covers and ω-covers", """
        markov-k-rothberger markov-k-menger strategically-k-rothberger strategically-k-menger
        k-rothberger k-menger k-lindelof omega-rothberger omega-menger omega-lindelof
    """),
    ("selection-comparisons", "Comparing cover games", """
        countable-k-network countable-network k-lindelof omega-lindelof lindelof omega-menger menger
        omega-rothberger rothberger strategically-rothberger strategically-menger
        strategically-k-menger markov-k-menger markov-menger
    """),
    ("games", "Topological games", """
        corson-compact pseudometrizable embeds-in-w-group proximal completely-regular w-space
        first-countable frechet-urysohn countably-paracompact strongly-collectionwise-normal
        collectionwise-normal
    """),
    ("embeddings", "Euclidean embeddings", """
        embeddable-in-real-line embeddable-in-euclidean-space second-countable metrizable
        countable-dimensional has-countable-dispersion-set finite-dimensional
        topological-manifold-with-boundary topological-manifold go-space
    """),
    ("complexes", "CW complexes", """
        discrete cw-complex paracompact perfectly-normal sequential countable-dimensional
        locally-contractible monotonically-normal sigma-locally-finite-network submetrizable
        weakly-infinite-dimensional normal
    """),
    ("manifolds", "Manifolds", """
        topological-manifold topological-manifold-with-boundary locally-one-euclidean
        locally-n-euclidean locally-euclidean locally-half-line locally-n-euclidean-half-space
        locally-euclidean-half-space locally-metrizable second-countable t2 locally-orderable
        locally-contractible locally-compact discrete
    """),
    ("homotopy", "Homotopy and the fundamental group", """
        contractible weakly-contractible simply-connected aspherical abelian-fundamental-group
        finite-fundamental-group finitely-generated-fundamental-group torsion-free-fundamental-group
        unique-path-class path-connected trivial-first-homology
    """),
    ("order-homotopy", "Paths in ordered spaces", """
        linearly-orderable go-space locally-orderable abelian-fundamental-group aspherical
        semilocally-simply-connected finite-fundamental-group torsion-free-fundamental-group
        torsion-free-homology
    """),
    ("disconnected-homotopy", "Paths and clopen sets", """
        ultraparacompact zero-dimensional aspherical semilocally-simply-connected
        abelian-fundamental-group finite-fundamental-group torsion-free-fundamental-group
        torsion-free-homology trivial-first-homology
    """),
    ("paths-homotopy", "Biconnected and totally path disconnected spaces", """
        biconnected totally-path-disconnected aspherical semilocally-simply-connected
        abelian-fundamental-group finite-fundamental-group torsion-free-fundamental-group
        torsion-free-homology trivial-first-homology
    """),
    ("special-homotopy", "Homotopy in door and cofinite spaces", """
        door has-cofinite-topology aspherical finite-fundamental-group torsion-free-fundamental-group
        torsion-free-homology trivial-first-homology
    """),
    ("local-homotopy", "Local contractibility", """
        locally-contractible lc locally-simply-connected lc-one weakly-locally-contractible
        semilocally-contractible weakly-locally-simply-connected semilocally-simply-connected
        locally-path-connected open-path-components contractible simply-connected
    """),
    ("homology", "Homology", """
        acyclic rationally-acyclic finitely-generated-homology torsion-free-homology
        trivial-first-homology simply-connected weakly-contractible path-connected open-components
        euler-characteristic-zero artinian finitely-generated-fundamental-group
    """),
    ("homogeneity", "Homogeneity", """
        discrete indiscrete strongly-2-homogeneous bihomogeneous homogeneous uniquely-homogeneous
        strongly-locally-homogeneous open-orbits finitely-many-orbits countable-dense-homogeneous
        has-cofinite-topology partition-topology connected-quasicomponents r0
    """),
    ("maps", "Self-maps and homeomorphisms", """
        rigid abelian-homeomorphism-group finite-homeomorphism-group countable-homeomorphism-group
        torsion-homeomorphism-group compact-open-homeo-group finite countable-endomorphisms
        fixed-point-property homeomorphism-fixed-point-property almost-discrete countable t0
    """),
    ("map-countability", "Self-maps, orbits and the compact-open topology", """
        finite countable-endomorphisms countable-homeomorphism-group countable metacompact
        pseudocompact compact-open-homeo-group finite-homeomorphism-group artinian locally-finite
        noetherian partition-topology finitely-many-open-sets finitely-many-orbits door
    """),
    ("groups", "Topological groups and vector spaces", """
        real-tvs-topology admits-topological-group-structure bihomogeneous completely-regular h-space
        injectively-path-connected contractible abelian-fundamental-group locally-injectively-path-connected locally-contractible
        strongly-locally-homogeneous
    """),
]
