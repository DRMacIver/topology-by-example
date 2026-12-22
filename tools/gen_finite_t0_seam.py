"""Two copies of the 154-point cylinder with a common four-point circle."""


from gen_finite_t0_paired_orders import finite, projected
from gen_finite_t0_seifert_rows import CORE
from gen_finite_t0_small_joined import cylinder


NAMESPACE = "TopologyByExample.FinitePoset.SeamOrders"


def double():
    """Identify the top circles after a half-turn on one copy."""
    x = cylinder()
    sides = x[:150] + tuple(m << 150 for m in x[:150])
    mask = (1 << 150) - 1
    return sides + tuple((x[i] & mask) | ((x[i ^ 1] & mask) << 150)
                         | ((x[i] >> 150) << 300) for i in range(150, 154))


def attach(x, p):
    """Identify the last point of the extra sphere with a chosen maximum."""
    assert projected.ups_of(x)[p] == 1 << p
    y = list(CORE[:-1]) + [m << 79 for m in x]
    y[p + 79] |= CORE[-1] ^ (1 << 79)
    return tuple(y)


def cores():
    x = double()
    y = attach(x, 79)
    return x, y, attach(y, 229 + 79)


def mask(labels):
    return sum(1 << i for i in labels)


def format_blocks(text):
    """Scope style exceptions to the affected generated literal tables."""
    out = []
    for block in text.split("\n\n"):
        if block.count("\n") > 180 and "linter.longDeclaration" not in block:
            block = "set_option linter.longDeclaration false in\n" + block
        if any(len(line) > 100 for line in block.splitlines()):
            block = "set_option linter.style.longLine false in\n" + block
        out.append(block)
    return "\n\n".join(out)
