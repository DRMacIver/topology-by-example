"""Formatting policy for the controlled command grammar of study certificates.

This is not a Lean parser. The generators emit column-zero commands, one-line
attributes and declaration docstrings; proof bodies remain indented. Preserve
those bytes and scope resource options to individual generated commands.
"""

import re


GENERATED_STYLE = """-- Generated expressions and proof tables are not manually line-wrapped.
set_option linter.style.longLine false
-- Exhaustive finite tables and case proofs can exceed the hand-written declaration limit.
set_option linter.longDeclaration false
"""
HEARTBEATS = """set_option maxHeartbeats 0 in
-- The generated table or proof scales with the selected finite theory and witness inventory.
"""
_COMMAND = re.compile(
    r'^(?:(?:public|private|protected|noncomputable|unsafe|nonrec)\s+)*'
    r'(?:def|abbrev|theorem|lemma|example|instance|opaque|axiom|inductive|structure|class|assert_standard_axioms)\b')
_ATTRIBUTE = re.compile(r'^@\[[^\n]*\]\s*$')


_PRIVATE_TERM = re.compile(
    r'^private\s+(?:noncomputable\s+)?(?:abbrev|theorem)\b'
)
_TERM_THEOREM = re.compile(
    r'^(?:private\s+)?theorem\b'
)
_CERT_DEF = re.compile(
    r'^noncomputable\s+def\s+cert\d+\b'
)


def scoped_heartbeats(source: str, *, skip_private_terms: bool = False,
                      skip_term_theorems: bool = False,
                      skip_cert_defs: bool = False) -> str:
    """Give each generated declaration/assertion its own explained resource scope.

    Documentation and attributes stay attached to the declaration inside the
    scope. Unexpected commands after such a prefix fail instead of being moved.
    Nested proof lines, imports, namespaces and other context are untouched.
    When ``skip_private_terms`` is set, private term-mode abbreviations and
    theorems (those not starting a ``:= by`` tactic block) run under Lean's
    default heartbeat budget instead of wrapping each one in ``set_option``.
    When ``skip_term_theorems`` is set, non-tactic theorems (e.g. shared
    base-space term proofs) also omit the per-declaration override.
    When ``skip_cert_defs`` is set, pure-constructor ``noncomputable def certN``
    tree definitions also omit the per-declaration override.
    """
    output, prefix = [], []
    in_doc = False
    for line in source.splitlines(keepends=True):
        if in_doc:
            prefix.append(line)
            in_doc = '-/' not in line
        elif line.startswith('/--'):
            prefix.append(line)
            in_doc = '-/' not in line
        elif _ATTRIBUTE.fullmatch(line.rstrip('\n')):
            prefix.append(line)
        elif _COMMAND.match(line):
            stripped = line.rstrip('\n')
            skip = (
                (skip_private_terms and _PRIVATE_TERM.match(line) and not stripped.endswith(':= by'))
                or (skip_term_theorems and _TERM_THEOREM.match(line) and not stripped.endswith(':= by'))
                or (skip_cert_defs and _CERT_DEF.match(line))
            )
            if skip:
                output.extend([*prefix, line])
            else:
                output.extend([HEARTBEATS, *prefix, line])
            prefix = []
        elif prefix and (not line.strip() or line.startswith('--')):
            prefix.append(line)
        elif prefix:
            raise ValueError('unexpected generated command after declaration documentation or attributes')
        else:
            output.append(line)
    if prefix:
        raise ValueError('unfinished generated declaration documentation or attributes')
    return ''.join(output)
