"""Reading order and overlapping selections for the catalogue's implication diagrams.

These are editorial selections of property IDs only. The graph supplies every arrow.
"""

TOPICS = [
    ("separation", "Separation axioms", """
        tychonoff-space completely-regular regular-hausdorff regular functionally-hausdorff
        urysohn t2 t1 t0 r1 r0 semi-hausdorff t-d semiregular
    """),
    ("normality", "Normality", """
        metrizable perfectly-normal-t1 perfectly-normal completely-normal-hausdorff
        completely-normal normal-hausdorff normal pseudonormal shrinking dowker t2 t1
    """),
    ("collectionwise", "Collectionwise separation", """
        metrizable monotonically-normal hereditarily-collectionwise-normal strongly-collectionwise-normal
        collectionwise-normal collectionwise-hausdorff completely-normal normal fully-normal fully-t4
        paracompact t1
    """),
    ("hausdorff", "Weaker Hausdorff conditions", """
        t2 kc-square kc-space strongly-kc weak-hausdorff unique-sequential-limits
        k1-hausdorff k2-hausdorff t1 countable-sets-closed closed-retracts locally-hausdorff
    """),
    ("compactness", "Compactness", """
        compact omega-bounded countably-compact sequentially-compact pseudocompact
        limit-point-compact countable-extent sigma-compact lindelof hemicompact
    """),
    ("local-compactness", "Local compactness", """
        compact locally-compact locally-relatively-compact weakly-locally-compact core-compact
        sigma-locally-compact sigma-compact compact-open-basis c-space b-space
    """),
    ("compact-classes", "Classes of compact spaces", """
        eberlein-compact corson-compact dyadic continuum-space stonean stone-space spectral
        compact t2 connected extremally-disconnected totally-disconnected
    """),
    ("covers", "Refinements of covers", """
        compact metrizable hereditarily-paracompact ultraparacompact strongly-paracompact
        paracompact subparacompact submetacompact countably-paracompact countably-metacompact
        metacompact para-lindelof meta-lindelof lindelof
    """),
    ("lindelof", "Lindelöfness and separability", """
        second-countable countable-network hereditarily-separable hereditarily-lindelof countable-spread
        countable-extent separable lindelof countable-chain-condition weakly-lindelof
        countable-pi-weight countable countable-tightness
    """),
    ("networks", "Bases and networks", """
        second-countable countable-k-network countable-network sigma-locally-finite-base
        sigma-locally-finite-k-network sigma-locally-finite-network aleph-zero-space aleph-space
        cosmic sigma-space regular-hausdorff
    """),
    ("sequences", "Sequences and tightness", """
        first-countable w-space frechet-urysohn weakly-first-countable sequential countable-tightness
        well-based radial pseudoradial countable-pi-character countable-pi-weight second-countable
    """),
    ("alpha", "Convergence of sequences", """
        first-countable w-space alpha-1 alpha-1-5 alpha-2 alpha-3 alpha-4
    """),
    ("k-spaces", "Compactly generated spaces", """
        compact k-omega-3-space k-omega-1-space k3-space k2-space k1-space sequential
        cgwh weak-hausdorff k1-hausdorff
    """),
    ("metrics", "Metrizability", """
        ultrametrizable metrizable pseudometrizable locally-metrizable locally-pseudometrizable
        moore-space developable semimetrizable symmetrizable first-countable weakly-first-countable
        sigma-locally-finite-base locally-hausdorff
    """),
    ("diagonal", "Diagonals and submetrizability", """
        metrizable separable-compression submetrizable functionally-hausdorff urysohn t2
        gdelta-diagonal gdelta-points t1 strongly-kc kc-space gdelta-space r0
    """),
    ("completeness", "Completeness and category", """
        polish completely-metrizable metrizable separable cech-complete tychonoff-space
        hereditarily-realcompact realcompact dieudonne-complete completely-regular
        strongly-choquet baire scattered has-isolated-point second-category
    """),
    ("connectedness", "Connectedness", """
        embedded-arc-connected arc-connected unique-path-class path-connected sigma-connected
        has-dispersion-point biconnected connected continuum-space fixed-point-property
        cut-point-space has-cut-point strongly-connected
    """),
    ("local-connectedness", "Local connectedness", """
        locally-embedded-arc-connected locally-arc-connected locally-path-connected locally-connected
        open-components open-path-components connected-quasicomponents connected path-connected
        weakly-locally-simply-connected
    """),
    ("extremes", "Hyperconnectedness and ultraconnectedness", """
        indiscrete has-generic-point has-focal-point hereditarily-connected hyperconnected
        ultraconnected strongly-connected connected locally-connected path-connected
        extremally-disconnected pseudocompact
    """),
    ("disconnection", "Disconnectedness", """
        discrete totally-separated totally-disconnected punctiform totally-path-disconnected
        sequentially-discrete has-countable-dispersion-set has-dispersion-point
        zero-dimensional connected-quasicomponents functionally-hausdorff stone-space
    """),
    ("clopen", "Clopen sets and function spaces", """
        discrete hyperconnected extremally-disconnected basically-disconnected p-space
        cozero-complemented zero-set-f-space f-space perfectly-normal strongly-connected
    """),
    ("dimension", "Dimension", """
        discrete ultrametrizable ultranormal strongly-zero-dimensional zero-dimensional
        countable-dimensional finite-dimensional dim-at-most-one weakly-infinite-dimensional normal
        finite-cantor-bendixson-rank embeddable-in-real-line countable
    """),
    ("order", "Ordered spaces", """
        ordinal-space complete-linearly-orderable linearly-orderable go-space locally-orderable
        t2 locally-hausdorff completely-normal scattered radial
    """),
    ("sobriety", "Sobriety and coherence", """
        spectral sober well-filtered quasi-sober locally-hausdorff t2 t0 d-space
        kc-space coherent anticompact compact-open-basis noetherian
    """),
    ("finite", "Finiteness conditions", """
        finite finitely-many-open-sets noetherian artinian locally-finite locally-countable
        alexandrov compact has-cofinite-topology scott second-countable
    """),
    ("special", "Discrete and indiscrete spaces", """
        subsingleton discrete indiscrete partition-topology alexandrov almost-discrete
        door t0 pseudometrizable toronto has-cofinite-topology scattered
    """),
    ("cardinality", "Cardinality and density", """
        countably-infinite countable cardinality-aleph-one cardinality-less-than-c cardinality-c
        cardinality-at-most-c cardinality-less-than-2-to-c cardinality-at-most-2-to-c below-measurable
        density-at-most-c weight-at-most-c separable separable-compression
    """),
    ("points", "Small spaces and cut points", """
        empty-space-property subsingleton finite at-least-four-points at-least-three-points
        has-cut-point cut-point-space connected
    """),
    ("selection", "Menger and Rothberger properties", """
        countable sigma-compact markov-rothberger markov-menger 2-markov-menger strategically-menger
        strategically-rothberger menger rothberger lindelof
    """),
    ("selection-variants", "Selection principles for k-covers and ω-covers", """
        markov-k-rothberger markov-k-menger strategically-k-rothberger strategically-k-menger
        k-rothberger k-menger k-lindelof omega-rothberger omega-menger omega-lindelof
    """),
    ("games", "Topological games", """
        corson-compact pseudometrizable embeds-in-w-group proximal completely-regular w-space
        first-countable frechet-urysohn
    """),
    ("embeddings", "Euclidean embeddings", """
        embeddable-in-real-line embeddable-in-euclidean-space second-countable metrizable
        dim-at-most-one countable-dimensional has-countable-dispersion-set
    """),
    ("complexes", "CW complexes", """
        discrete cw-complex locally-path-connected paracompact perfectly-normal sequential t2
    """),
    ("manifolds", "Manifolds", """
        topological-manifold topological-manifold-with-boundary locally-one-euclidean
        locally-n-euclidean locally-euclidean locally-half-line locally-n-euclidean-half-space
        locally-euclidean-half-space locally-metrizable second-countable t2
    """),
    ("homotopy", "Homotopy and the fundamental group", """
        contractible weakly-contractible simply-connected aspherical abelian-fundamental-group
        finite-fundamental-group finitely-generated-fundamental-group torsion-free-fundamental-group
        unique-path-class path-connected trivial-first-homology
    """),
    ("local-homotopy", "Local contractibility", """
        locally-contractible lc locally-simply-connected lc-one weakly-locally-contractible
        semilocally-contractible weakly-locally-simply-connected semilocally-simply-connected
        locally-path-connected open-path-components
    """),
    ("homology", "Homology", """
        contractible acyclic rationally-acyclic finitely-generated-homology torsion-free-homology
        trivial-first-homology simply-connected connected
    """),
    ("homogeneity", "Homogeneity", """
        discrete indiscrete strongly-2-homogeneous bihomogeneous homogeneous uniquely-homogeneous
        strongly-locally-homogeneous open-orbits finitely-many-orbits countable-dense-homogeneous
    """),
    ("maps", "Self-maps and homeomorphisms", """
        rigid abelian-homeomorphism-group finite-homeomorphism-group countable-homeomorphism-group
        torsion-homeomorphism-group compact-open-homeo-group finite countable-endomorphisms
        fixed-point-property homeomorphism-fixed-point-property almost-discrete
    """),
    ("groups", "Topological groups and vector spaces", """
        real-tvs-topology admits-topological-group-structure bihomogeneous completely-regular
        h-space arc-connected contractible
    """),
]
