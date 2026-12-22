"""Check the construction interfaces against the compiled library, using catalogue data."""

from topology_by_example import catalogue

NS = "TopologyByExample.PartitionModels."
CARD = "Cardinal.{0}"

# Fields, catalogue properties, and the right sides of the mixed and
# uniform tests. A Boolean here denotes a positive or negative conclusion.
FIELDS = (
    ("partition", "partition-topology", True, True),
    ("opens", "finitely-many-open-sets", False, False),
    ("second", "second-countable", "max s b ≤ ℵ₀", "d ≤ ℵ₀"),
    ("weight", "weight-at-most-c", "max s b ≤ 𝔠", "d ≤ 𝔠"),
    ("isolated", "has-isolated-point", "s ≠ 0", "a = 1"),
    ("fixed", "homeomorphism-fixed-point-property", "s = 1", False),
    ("limit", "limit-point-compact", "s < ℵ₀", "a ≠ 1"),
    ("extent", "countable-extent", "s ≤ ℵ₀", "a ≠ 1 ∨ d ≤ ℵ₀"),
    ("large", "closed-discrete-continuum", "𝔠 ≤ s", "a = 1 ∧ 𝔠 ≤ d"),
    ("locallyFinite", "locally-finite", "small", "a < ℵ₀"),
    ("locallyCountable", "locally-countable", "cnt", "a ≤ ℵ₀"),
    ("localPaths", "locally-injectively-path-connected", "paths", "a = 1 ∨ 𝔠 ≤ a"),
    ("dispersion", "has-countable-dispersion-set", "cnt ∧ b ≤ ℵ₀", "a = 1 ∨ a ≤ ℵ₀ ∧ d ≤ ℵ₀"),
    ("orbits", "finitely-many-orbits", "few", True),
)


def variables(names, ty):
    return [["hyp", name, ty] for name in names.split()]


def claims(c):
    mixed = variables("k s b", CARD)
    uniform = variables("d a", CARD)
    common = mixed + [
        ["hyp", "hb", "ℵ₀ ≤ b"], ["hyp", "hs", "s ≤ k"], ["hyp", "hk", "b ≤ k"],
    ]
    for name, params, body in (
        ("uniform_blocks", uniform + [["hyp", "hd", "ℵ₀ ≤ d"], ["hyp", "ha", "1 ≤ a"]],
         "UniformProfile X d a"),
        ("without_paths", common + [
            ["hyp", "x", CARD], ["hyp", "few", "Prop"], ["hyp", "hx", "2 < x"],
            ["hyp", "hu", "x ≤ k"], ["hyp", "ha", "max s b = k ∨ x = k"]],
         "Profile X k s b (x < ℵ₀) (x ≤ ℵ₀) False few"),
        ("few_with_paths", common + [["hyp", "hc", "𝔠 ≤ k"], ["hyp", "hm", "s ≠ 0 ∨ 𝔠 < k"]],
         "Profile X k s b False False True True"),
        ("many_with_paths", common + [["hyp", "hr", NS + "Room k"]],
         "Profile X k s b False False True False"),
    ):
        yield catalogue.claim(name, params, ["existsSpace", NS + body],
                              NS + name, [v[1] for v in params])

    for i, (structure, params, description, total, action) in enumerate((
        ("Profile", mixed + variables("small cnt paths few", "Prop"),
         "Profile X k s b small cnt paths few", "k", "mixed"),
        ("UniformProfile", uniform, "UniformProfile X d a", "max d a", "homogeneous"),
    )):
        context = catalogue.spaces(level="Type") + params + [["hyp", "h", NS + description]]
        prefix = NS + structure + "."
        yield catalogue.claim(prefix + "size", context, ["=", "Cardinal.mk X", total],
                              prefix + "size", ["h"])
        yield catalogue.claim(prefix + action, context,
                              catalogue.sign(i == 1, c.properties["homogeneous"].lean),
                              prefix + action, ["h"])
        if i == 1:
            yield catalogue.claim(prefix + "t0", context, ["iff", c.properties["t0"].lean, "a = 1"],
                                  prefix + "t0", ["h"])
        for field, prop, *tests in FIELDS:
            p = c.properties[prop].lean
            rhs = tests[i]
            target = catalogue.sign(rhs, p) if isinstance(rhs, bool) else ["iff", p, rhs]
            yield catalogue.claim(prefix + field, context, target, prefix + field, ["h"])

    large_power = [
        ["hyp", "h", "𝔠 < Cardinal.aleph.{0} Ordinal.omega0"],
        ["hyp", "hp", "Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠"],
    ]
    yield catalogue.claim("room_power", large_power, NS + "Room.{0} (2 ^ 𝔠)",
                          NS + "room_power", ["h", "hp"])
    yield catalogue.claim("room_gap", large_power,
                          "∃ k : Cardinal.{0}, 𝔠 < k ∧ k < 2 ^ 𝔠 ∧ " + NS + "Room k",
                          NS + "room_gap", ["h", "hp"])
    yield catalogue.claim("exists_room", [],
                          "∃ k : Cardinal.{0}, 2 ^ 𝔠 < k ∧ " + NS +
                          "Room k ∧ TopologyByExample.BelowMeasurable k.out",
                          NS + "exists_room")
    above = [["hyp", "X", "Type"],
             ["hyp", "h", ["not", c.properties["below-measurable"].lean]]]
    yield catalogue.claim("room_of_not_below", above, NS + "Room (Cardinal.mk X)",
                          NS + "room_of_not_below", ["h"])
    paths = catalogue.spaces() + [
        ["inst", "part", c.properties["partition-topology"].lean],
        ["inst", "paths", c.properties["locally-injectively-path-connected"].lean],
        ["hyp", "ho", ["not", c.properties["finitely-many-orbits"].lean]],
    ]
    yield catalogue.claim("room_of_infinite_orbits", paths, NS + "Room (Cardinal.mk X)",
                          "TopologyByExample.PartitionTopologySpace.room_of_infinite_orbits", ["ho"])


def check(c):
    catalogue.run_checks(list(claims(c)), [
        "TopologyByExample.Theorems.Partition" + suffix
        for suffix in ("Patterns", "Uniform", "PathOrbits")
    ])
