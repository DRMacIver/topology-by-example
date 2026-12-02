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


def scoped_heartbeats(source: str) -> str:
    """Give each generated declaration/assertion its own explained resource scope.

    Documentation and attributes stay attached to the declaration inside the
    scope. Unexpected commands after such a prefix fail instead of being moved.
    Nested proof lines, imports, namespaces and other context are untouched.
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
