#!/usr/bin/env python3
"""Deep operator-closure, minimal-unwitnessed-assignment (size <= 3), SCC clustering,
and open-problem admission pipeline for Topology by Example.

Subcommands:
    uv run tools/frontier_closure.py export  --work-dir work/frontier/run
    uv run tools/frontier_closure.py closure --work-dir work/frontier/run [--threads 12]
    uv run tools/frontier_closure.py cluster --work-dir work/frontier/run \\
        [--preset curated-100|main|all] [--properties p1,p2,...] \\
        --out work/frontier/scc-candidates.json [--threads 12]
    uv run tools/frontier_closure.py admit   --candidates work/frontier/scc-candidates.json \\
        [--shards 8] [--shard-prefix Curated100Shard] [--def-prefix Curated100Frontier] \\
        [--dry-run]

Compiles ``tools/frontier_closure_engine.c`` on demand for the current property count
and bit-for-bit verifies it against ``topology_by_example.frontier._CandidateEvaluator``.

Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
"""
from __future__ import annotations

import argparse
from collections import Counter
from collections.abc import Collection
from datetime import date
import hashlib
import itertools
import json
import math
import os
from pathlib import Path
import re
import struct
import subprocess
import sys
import textwrap
import time

from pysat.solvers import Glucose4

REPO_ROOT = Path(__file__).resolve().parents[1]
if str(REPO_ROOT / "src") not in sys.path:
    sys.path.insert(0, str(REPO_ROOT / "src"))

from topology_by_example.construct import Refutations
from topology_by_example.content import Content, established_conditions, load_content, space_requirements, space_row
from topology_by_example.content_lean import _expr, _lit, needed_hand_written_modules
from topology_by_example.expand_open_problems import (
    DEFAULT_CATALOGUE_PATH,
    DEFAULT_FRONTIER_LEAN,
    DOMAIN_LABELS,
    FRONTIER_NAMESPACE,
    ExistingOpenProblemsIndex,
    _OPEN_PROBLEMS_LEAN_ALIASES,
    _extract_query_from_lean_body,
    _parse_frontier_lean_defs,
    _recompute_catalogue_summary,
    synthesize_existence_prop,
)
from topology_by_example.frontier import _Bits, _CandidateEvaluator, closure
from topology_by_example.mathlib_crosswalk import LEAN_DIR
from topology_by_example.open_problems import validate_difficulty
from topology_by_example.reconstruction import EXISTS, compact

ENGINE_SRC = Path(__file__).resolve().with_name("frontier_closure_engine.c")
OP_DIR = LEAN_DIR / "TopologyByExample" / "OpenProblems"
SHARD_DIR = OP_DIR / "FrontierMined"
OPEN_PROBLEMS_ROOT = LEAN_DIR / "TopologyByExample" / "OpenProblems.lean"

# Curated 32 extra properties added to the 68 main properties to form the curated-100 set.
CURATED_EXTRA_32: tuple[str, ...] = (
    "finite", "weight-at-most-c",
    "baire", "linearly-orderable", "submetrizable", "realcompact", "p-space", "hereditarily-lindelof",
    "hereditarily-separable", "hereditarily-paracompact", "radial",
    "has-nontrivial-convergent-sequence", "contains-beta-nat", "dyadic", "corson-compact",
    "sober", "alexandrov", "noetherian", "core-compact", "well-filtered", "d-space",
    "homogeneous", "admits-topological-group-structure", "rigid", "countable-dense-homogeneous",
    "cw-complex", "contractible", "simply-connected", "fixed-point-property",
    "aspherical", "abelian-fundamental-group", "torsion-free-fundamental-group",
)

CONSISTENT_AXIOM_SETS: dict[str, frozenset[str]] = {
    "CH": frozenset({"ch"}),
    "~CH": frozenset({"~ch"}),
    "diamond": frozenset({"diamond", "ch", "diamond-stat"}),
    "MA(aleph1)": frozenset({"martins-axiom-aleph-one", "martins-axiom-sigma-centred", "~ch"}),
    "MA(aleph1)+NSV": frozenset({"martins-axiom-aleph-one", "nsv-tower", "~ch"}),
    "MA(sc)+~CH": frozenset({"martins-axiom-sigma-centred", "sigma-centred-nsv-tower", "~ch"}),
    "PFA+t=c": frozenset({"pfa", "tower-number-continuum", "martins-axiom-aleph-one", "martins-axiom-sigma-centred", "~ch"}),
    "2^aleph1>c": frozenset({"two-pow-aleph-one-gt-continuum"}),
    "Souslin": frozenset({"binary-souslin-tree"}),
    "b=a1+~CH": frozenset({"bounding-number-aleph-one", "~ch"}),
    "2^a1=c+s=a1+Souslin": frozenset({"binary-souslin-tree", "continuum-power-aleph-one", "splitting-number-aleph-one"}),
    "club-guessing*": frozenset({"club-guessing-star"}),
    "t=a1": frozenset({"tower-number-aleph-one"}),
    "t=c": frozenset({"tower-number-continuum"}),
    "c=a2": frozenset({"continuum-aleph-two", "~ch"}),
}

HOMEO_PROPS = {"homogeneous", "rigid", "countable-dense-homogeneous", "admits-topological-group-structure"}
DIM_HOMOTOPY_PROPS = {
    "zero-dimensional", "cw-complex", "contractible", "simply-connected", "fixed-point-property",
    "aspherical", "abelian-fundamental-group", "torsion-free-fundamental-group",
    "injectively-path-connected", "locally-injectively-path-connected", "path-connected", "locally-path-connected", "biconnected",
}
COMPACT_PROPS = {
    "compact", "sequentially-compact", "countably-compact", "pseudocompact",
    "corson-compact", "dyadic", "contains-beta-nat", "scattered", "extremally-disconnected", "p-space",
}
SET_THEORETIC_PROPS = {
    "countable-tightness", "radial", "hereditarily-separable", "hereditarily-lindelof",
    "hereditarily-paracompact", "perfectly-normal", "completely-normal",
    "cardinality-less-than-c", "cardinality-at-most-2-to-c", "weight-at-most-c", "countable-chain-condition",
}
DOMAIN_PROPS = {
    "sober", "alexandrov", "noetherian", "core-compact", "well-filtered",
    "d-space", "baire", "kc-space", "kc-square", "coherent",
}


CM_BITS = 8
CM_SHIFT = 64 - CM_BITS
CM_MASK = (1 << CM_BITS) - 1
MAX_COND_MASKS = 1 << CM_BITS


def state_layout(n_props: int) -> tuple[int, int, int, int, int]:
    """Return ``(W, NW_LITS, NW, LIT_LAST_MASK, LAST_MASK)`` matching ``frontier_closure_engine.c``."""
    w = 2 * n_props
    nw_lits = (w + 63) // 64
    nw = (w + CM_BITS + 63) // 64
    lit_last_bits = w - 64 * (nw_lits - 1)
    lit_last_mask = (1 << 64) - 1 if lit_last_bits == 64 else (1 << lit_last_bits) - 1
    last_mask = 0 if nw > nw_lits else lit_last_mask
    return w, nw_lits, nw, lit_last_mask, last_mask


def int_to_u64s(val: int, n_words: int) -> list[int]:
    raw = (val & ((1 << (64 * n_words)) - 1)).to_bytes(8 * n_words, "little")
    return list(struct.unpack(f"<{n_words}Q", raw))


def compile_engine(
    n_props: int,
    max_clause_words: int = 64,
    cache_dir: Path | None = None,
    *,
    opt_level: str = "-O3",
) -> Path:
    """Compile ``frontier_closure_engine.c`` for ``n_props`` into ``cache_dir`` (cached by hash)."""
    if cache_dir is None:
        cache_dir = REPO_ROOT / "work" / "frontier" / "bin"
    cache_dir.mkdir(parents=True, exist_ok=True)
    src_hash = hashlib.sha256(ENGINE_SRC.read_bytes()).hexdigest()[:10]
    cw = max(64, max_clause_words)
    opt_tag = opt_level.lstrip("-")
    bin_path = cache_dir / f"frontier_closure_engine_p{n_props}_c{cw}_{opt_tag}_{src_hash}"
    if bin_path.exists():
        return bin_path
    cc = os.environ.get("CC", "cc")
    cmd = [
        cc, opt_level, "-Wall", "-Wextra",
        f"-DN_PROPS={n_props}",
        f"-DMAX_CLAUSE_WORDS={cw}",
        "-pthread",
        str(ENGINE_SRC),
        "-o", str(bin_path),
    ]
    subprocess.run(cmd, check=True)
    return bin_path


def _result_conditions(rules, args):
    return frozenset(
        cid for cid, rule in rules
        if rule == "always" or (
            all(cid in cs for cs in args) if rule == "all" else any(cid in cs for cs in args)
        )
    )


def _condition_table(conds, inputs, operators):
    """Map eight-bit state codes to condition sets, including every operator output."""
    if len(conds) <= 4:
        # Old archives index directly by mask and have at least four slots.
        return [frozenset(cid for i, cid in enumerate(conds) if (m >> i) & 1)
                for m in range(1 << max(2, len(conds)))]
    if len(conds) > 64:
        raise ValueError("condition sets must fit in a 64-bit word")
    sets = {frozenset(), *inputs}
    while len(sets) <= MAX_COND_MASKS:
        new = {_result_conditions(rules, args)
               for arity, rules in operators if rules is not None
               for args in itertools.product(sets, repeat=arity)}
        if new <= sets:
            return sorted(sets, key=lambda cs: (len(cs), sorted(cs)))
        sets.update(new)
    raise ValueError(f"more than {MAX_COND_MASKS} reachable condition sets for {CM_BITS}-bit state codes")


def _condition_codes(masks):
    # With zero or one condition the four-slot legacy table repeats entries.
    # Use the first slot, just like the mask itself and the cluster reader.
    codes = {}
    for i, cs in enumerate(masks):
        codes.setdefault(cs, i)
    return codes


def export_closure_data(content: Content, out_dir: Path, *,
                        operators: Collection[str] | None = None) -> tuple[Path, Path]:
    """Export compiled base spaces and operator programs to ``closure_data.bin`` and ``meta.json``.

    ``operators`` restricts the export to those operator ids (a test checks the engine on a few)."""
    t0 = time.perf_counter()
    out_dir.mkdir(parents=True, exist_ok=True)
    cl0 = closure(content, max_depth=0)
    bits = _Bits(content)
    ev = _CandidateEvaluator(content, (), "lean", bits)

    props = list(content.properties)
    conds = sorted(content.conditions)
    n_props = len(props)
    w, _nw_lits, nw, _lit_last_mask, _last_mask = state_layout(n_props)

    ops = sorted(
        (o for o in content.operators.values() if not o.stub and o.arity in (1, 2)
         and (operators is None or o.id in operators)),
        key=lambda o: o.id,
    )

    base_nodes = cl0.nodes
    initial = {ev._input(n)[1] for n in base_nodes}
    # Consistency-specific runs may start from additional named spaces.
    cond_memo = ev._cond_memo
    initial.update(frozenset(cid for cid, status in established_conditions(content, sid, _memo=cond_memo).items()
                             if status == "lean") for sid in content.spaces)
    masks = _condition_table(conds, initial, [(o.arity, ev._cond_rules(o.id)) for o in ops])
    n_cond_masks = len(masks)
    code = _condition_codes(masks)

    def result_code(state):
        return code[frozenset(cid for cid in conds if (state >> bits.cond[cid]) & 1)]

    programs = []
    op_meta = []
    max_lw = 0
    max_cw = 0
    prefix_prog_map: dict[int, tuple[int, int, int, bytes]] = {}
    for o in ops:
        rules = ev._cond_rules(o.id)
        if rules is None:
            continue
        prog_ids = []
        # Input conditions affect the result mask or enable transfer/implication clauses.
        # Reuse the program whenever the result mask and enabled clause sets match.
        seen = {}
        imp_conds = ev._implication_conds
        compact_pack_cache: dict[int, tuple] = {}
        for args in itertools.product(masks, repeat=o.arity):
            result = _result_conditions(rules, args)
            cond_tuple = (result, *args)
            own = (result & imp_conds) if ev._implications_own else cond_tuple
            act_mask = ev._active_transfer_mask(o.id, cond_tuple)
            dedup_key = (code[result], own, act_mask)
            if dedup_key not in seen:
                delta = ev._program_compact_delta(o.id, cond_tuple)
                if delta is not None and delta[0] <= 0xFFFF:
                    cid_obj = id(delta)
                    packed = compact_pack_cache.get(cid_obj)
                    if packed is None:
                        import array
                        n_lits_c, pref, e_units, e_bins, e_lstarts, e_llits = delta
                        # Emit each unique shared implication prefix once as an arity-0 compact program,
                        # and encode operator programs as tiny deltas referencing that prefix program.
                        pref_id = id(pref)
                        pinfo = prefix_prog_map.get(pref_id)
                        if pinfo is None:
                            _, _, _, pu, pb, pls, pll = pref
                            pu_a = array.array("H", pu)
                            pb_a = array.array("H", itertools.chain.from_iterable(pb))
                            pls_a = array.array("I", pls)
                            pll_a = array.array("H", pll)
                            if sys.byteorder != "little":
                                pu_a.byteswap(); pb_a.byteswap(); pls_a.byteswap(); pll_a.byteswap()
                            pu_b = pu_a.tobytes()
                            pref_pid = len(programs)
                            nlong_p = len(pls) - 1
                            programs.append((
                                "__prefix__", 0, 0, "compact",
                                (w, nlong_p, len(pu), len(pb), len(pll), pu_b, pb_a.tobytes(), pls_a.tobytes(), pll_a.tobytes()),
                            ))
                            pinfo = prefix_prog_map[pref_id] = (pref_pid, len(pu), nlong_p, pu_b)
                        pref_pid, nu_p, nlong_p, pu_b = pinfo
                        if e_units:
                            u_tail = array.array("H", e_units)
                            if sys.byteorder != "little":
                                u_tail.byteswap()
                            u_bytes = pu_b + u_tail.tobytes()
                        else:
                            u_bytes = pu_b
                        if e_bins:
                            eb_a = array.array("H", itertools.chain.from_iterable(e_bins))
                            if sys.byteorder != "little":
                                eb_a.byteswap()
                            eb_bytes = eb_a.tobytes()
                        else:
                            eb_bytes = b""
                        ls_a = array.array("I", e_lstarts)
                        ll_a = array.array("H", e_llits)
                        if sys.byteorder != "little":
                            ls_a.byteswap(); ll_a.byteswap()
                        packed = compact_pack_cache[cid_obj] = (
                            pref_pid, n_lits_c, nlong_p + (len(e_lstarts) - 1),
                            nu_p + len(e_units), len(e_bins), len(e_llits),
                            u_bytes, eb_bytes, ls_a.tobytes(), ll_a.tobytes(),
                        )
                    seen[dedup_key] = len(programs)
                    programs.append((o.id, o.arity, code[result], "delta", packed))
                else:
                    prog = ev._program(o.id, cond_tuple)
                    assert prog is not None
                    seen[dedup_key] = len(programs)
                    programs.append((o.id, o.arity, code[result], False, prog))
            prog_ids.append(seen[dedup_key])
        op_meta.append({"id": o.id, "arity": o.arity, "prog_ids": prog_ids})

    bin_path = out_dir / "closure_data.bin"
    with bin_path.open("wb") as f:
        f.write(struct.pack("<6I", n_props, len(conds), len(base_nodes), len(op_meta), len(programs), nw))
        state_mask = (1 << (64 * nw)) - 1
        for n in base_nodes:
            state, cs = ev._input(n)
            f.write((state & state_mask).to_bytes(8 * nw, "little") + struct.pack("<I", code[cs]))
        if len(conds) > 4:
            f.write(struct.pack("<I", n_cond_masks))
            for cs in masks:
                f.write(struct.pack("<Q", sum(1 << i for i, cid in enumerate(conds) if cid in cs)))
        for om in op_meta:
            pids = om["prog_ids"] + [0] * (n_cond_masks ** 2 - len(om["prog_ids"]))
            f.write(struct.pack(f"<I{n_cond_masks ** 2}I", om["arity"], *pids))
        long_bytes_cache: dict[tuple[int, int], bytes] = {}
        for _op_id, arity, res_cm, is_raw, prog in programs:
            if is_raw == "delta":
                pref_pid, n_lits, n_long, n_unit, n_bin, n_ll, u_b, b_b, ls_b, ll_b = prog
                n_lit_words = (n_lits + 63) // 64
                n_clause_words = max(1, (n_long + 63) // 64)
                max_lw = max(max_lw, n_lit_words)
                max_cw = max(max_cw, n_clause_words)
                f.write(struct.pack("<6I", arity | 0xC0000000, res_cm, n_lits, n_long, n_lit_words, n_clause_words))
                f.write(struct.pack("<4I", pref_pid, n_unit, n_bin, n_ll))
                f.write(u_b)
                f.write(b_b)
                f.write(ls_b)
                f.write(ll_b)
            elif is_raw == "compact":
                n_lits, n_long, n_unit, n_bin, n_ll, u_b, b_b, ls_b, ll_b = prog
                n_lit_words = (n_lits + 63) // 64
                n_clause_words = max(1, (n_long + 63) // 64)
                max_lw = max(max_lw, n_lit_words)
                max_cw = max(max_cw, n_clause_words)
                f.write(struct.pack("<6I", arity | 0x80000000, res_cm, n_lits, n_long, n_lit_words, n_clause_words))
                f.write(struct.pack("<3I", n_unit, n_bin, n_ll))
                f.write(u_b)
                f.write(b_b)
                f.write(ls_b)
                f.write(ll_b)
            elif is_raw:
                n_lits, long_clauses, (lit_b, cl_b, uc_b, us_b, uw_b, bc_b, sc_b, wc_b) = prog
                is_prepacked_long = (
                    type(long_clauses) is tuple
                    and len(long_clauses) == 2
                    and type(long_clauses[0]) is int
                    and type(long_clauses[1]) is bytes
                )
                n_long = long_clauses[0] if is_prepacked_long else len(long_clauses)
                n_lit_words = (n_lits + 63) // 64
                n_clause_words = max(1, (n_long + 63) // 64)
                max_lw = max(max_lw, n_lit_words)
                max_cw = max(max_cw, n_clause_words)
                f.write(struct.pack("<6I", arity, res_cm, n_lits, n_long, n_lit_words, n_clause_words))
                lit_bytes = 8 * n_lit_words
                clause_bytes = 8 * n_clause_words
                assert lit_b == lit_bytes
                f.write(uc_b)
                if cl_b == clause_bytes:
                    f.write(us_b)
                    f.write(uw_b)
                    f.write(bc_b)
                    f.write(sc_b)
                    f.write(wc_b)
                else:
                    zero_cl = bytes(clause_bytes)
                    f.write(zero_cl)
                    f.write(zero_cl)
                    f.write(bc_b)
                    f.write(bytes(clause_bytes * n_lits))
                    f.write(bytes(clause_bytes * n_lits))
                if is_prepacked_long:
                    f.write(long_clauses[1])
                else:
                    lb_key = (id(long_clauses), lit_bytes)
                    lb = long_bytes_cache.get(lb_key)
                    if lb is None:
                        lb = long_bytes_cache[lb_key] = b"".join([x.to_bytes(lit_bytes, "little") for x in long_clauses])
                    f.write(lb)
            else:
                (
                    unit_closed, unit_sat, unit_wake,
                    bin_closure, sat_closure, wake_closure,
                    long_clauses, _positives, _pos_shifted, _cond_mask, _arg_cache,
                ) = prog
                n_lits = (1 + arity) * w
                n_long = len(long_clauses)
                n_lit_words = (n_lits + 63) // 64
                n_clause_words = max(1, (n_long + 63) // 64)
                max_lw = max(max_lw, n_lit_words)
                max_cw = max(max_cw, n_clause_words)
                f.write(struct.pack("<6I", arity, res_cm, n_lits, n_long, n_lit_words, n_clause_words))
                # Each bitset is written as little-endian 64-bit words, which is its little-endian
                # byte string: one conversion a bitset, not one a word. (``to_bytes`` raises on a
                # value that does not fit, where the engine's layout would be violated anyway.)
                lit_bytes = 8 * n_lit_words
                clause_bytes = 8 * n_clause_words
                f.write(unit_closed.to_bytes(lit_bytes, "little"))
                f.write(unit_sat.to_bytes(clause_bytes, "little"))
                f.write(unit_wake.to_bytes(clause_bytes, "little"))
                f.write(b"".join([x.to_bytes(lit_bytes, "little") for x in bin_closure]))
                f.write(b"".join([x.to_bytes(clause_bytes, "little") for x in sat_closure]))
                f.write(b"".join([x.to_bytes(clause_bytes, "little") for x in wake_closure]))
                f.write(b"".join([x.to_bytes(lit_bytes, "little") for x in long_clauses]))

    # Test each condition mask that occurs, including rare side conditions
    # whose carriers need not occur among the first few named spaces.
    sample_indices = {}
    for i, node in enumerate(base_nodes):
        sample_indices.setdefault(ev._input(node)[1], i)
    samples = []
    sample_tasks = []
    sample_specs = []
    for op_i, om in enumerate(op_meta):
        op_id = om["id"]
        if om["arity"] == 1:
            for a_i in sorted(set(range(min(5, len(base_nodes)))) | set(sample_indices.values())):
                sample_tasks.append((op_id, (base_nodes[a_i],)))
                sample_specs.append((op_i, [a_i]))
        else:
            indices = sorted(set(range(min(3, len(base_nodes)))) | set(sample_indices.values()))
            for a_i in indices:
                for b_i in indices:
                    sample_tasks.append((op_id, (base_nodes[a_i], base_nodes[b_i])))
                    sample_specs.append((op_i, [a_i, b_i]))
    state_low_mask = (1 << w) - 1
    for (op_i, arg_idxs), res in zip(sample_specs, ev.apply_batch(sample_tasks), strict=True):
        if res is not None:
            state = res & state_low_mask
            cm = result_code(res)
            samples.append({"op": op_i, "args": arg_idxs, "words": int_to_u64s(state, nw), "cm": cm})
        else:
            samples.append({"op": op_i, "args": arg_idxs, "none": True})

    meta = {
        "n_props": n_props,
        "W": w,
        "NW": nw,
        "max_lw": max_lw,
        "max_cw": max_cw,
        "props": props,
        "conds": conds,
        "condition_sets": [sorted(cs) for cs in masks],
        "ops": [om["id"] for om in op_meta],
        "base_spaces": [n.text for n in base_nodes],
        "samples": samples,
    }
    meta_path = out_dir / "meta.json"
    meta_path.write_text(json.dumps(meta, indent=2) + "\n", encoding="utf-8")
    print(
        f"Exported {bin_path} ({bin_path.stat().st_size / 1e6:.2f} MB), "
        f"props={n_props}, NW={nw}, ops={len(op_meta)}, base={len(base_nodes)}, "
        f"samples={len(samples)} in {time.perf_counter() - t0:.2f}s",
        flush=True,
    )
    return bin_path, meta_path


def verify_engine(engine_path: Path, data_path: Path, meta: dict) -> int:
    """Bit-for-bit verify compiled C engine output against Python ``_CandidateEvaluator`` samples."""
    nw = int(meta["NW"])
    out = subprocess.check_output([str(engine_path), str(data_path), "verify"], text=True).strip().splitlines()
    samples = meta["samples"]
    if len(out) != len(samples):
        raise RuntimeError(f"verify sample count mismatch: {len(out)} vs {len(samples)}")
    for i, (line, sample) in enumerate(zip(out, samples)):
        parts = line.split()
        if sample.get("none"):
            if parts[-1] != "NONE":
                raise RuntimeError(f"Sample {i} expected NONE, got {line!r}")
        else:
            na = len(sample["args"])
            words = [int(x) for x in parts[1 + na : 1 + na + nw]]
            cm = int(parts[-1])
            if words != sample["words"] or cm != sample["cm"]:
                raise RuntimeError(
                    f"Sample {i} mismatch: got words={words} cm={cm}, "
                    f"expected words={sample['words']} cm={sample['cm']}"
                )
    return len(out)


def _merge_states(p1: Path, p2: Path, out: Path) -> int:
    b1 = p1.read_bytes()
    b2 = p2.read_bytes()
    n1 = struct.unpack_from("<Q", b1, 0)[0]
    n2 = struct.unpack_from("<Q", b2, 0)[0]
    out.write_bytes(struct.pack("<Q", n1 + n2) + b1[8:] + b2[8:])
    return n1 + n2


def sat_filter_prefix(prefix: Path, solver: Glucose4, props: list[str]) -> tuple[int, int]:
    """Filter ``<prefix>_unw{2,3}.bin`` into ``<prefix>_cons{2,3}.bin`` using SAT + model caching."""
    t0 = time.perf_counter()
    counts = []
    models: list[int] = []

    def to_sat(lit: int) -> int:
        v = (lit >> 1) + 1
        return v if (lit & 1) == 0 else -v

    for k in (2, 3):
        raw = Path(f"{prefix}_unw{k}.bin").read_bytes()
        n_unw = len(raw) // (2 * k)
        fmt = "<" + "H" * k
        out_buf = bytearray()
        n_cons = 0
        sat_calls = 0
        for tup in struct.iter_unpack(fmt, raw):
            mask = 0
            for lit in tup:
                mask |= 1 << lit
            hit = False
            for m in models:
                if (m & mask) == mask:
                    hit = True
                    break
            if not hit:
                sat_calls += 1
                if solver.solve(assumptions=[to_sat(lit) for lit in tup]):
                    hit = True
                    mdl = solver.get_model()
                    mb = 0
                    for sl in mdl:
                        pidx = abs(sl) - 1
                        if pidx < len(props):
                            mb |= 1 << (2 * pidx if sl > 0 else 2 * pidx + 1)
                    models.append(mb)
            if hit:
                out_buf.extend(struct.pack(fmt, *tup))
                n_cons += 1
        Path(f"{prefix}_cons{k}.bin").write_bytes(out_buf)
        counts.append(n_cons)
        print(
            f"  SAT {prefix.name} size {k}: {n_unw:,} unw -> {n_cons:,} consistent "
            f"(calls={sat_calls:,}, models={len(models):,})",
            flush=True,
        )
    print(f"  SAT filter done in {time.perf_counter() - t0:.2f}s", flush=True)
    return counts[0], counts[1]


def _run_cmd(cmd: list[str]) -> None:
    print(">>", " ".join(cmd), flush=True)
    subprocess.run(cmd, check=True)


def run_closure(work_dir: Path, threads: int = 12, content: Content | None = None) -> dict:
    """Run bit-for-bit verification, deep operator closure to fixpoint, and SAT filtering."""
    t0 = time.perf_counter()
    if content is None:
        content = load_content()
    data_path = work_dir / "closure_data.bin"
    meta_path = work_dir / "meta.json"
    if not data_path.exists() or not meta_path.exists():
        export_closure_data(content, work_dir)
    meta = json.loads(meta_path.read_text(encoding="utf-8"))
    props = meta["props"]
    n_props = len(props)
    prop_idx = {p: i for i, p in enumerate(props)}
    _w, _nw_lits, nw, _lit_last_mask, last_mask = state_layout(n_props)

    eng = compile_engine(n_props, max_clause_words=int(meta["max_cw"]), cache_dir=work_dir / "bin")
    n_verified = verify_engine(eng, data_path, meta)
    print(f"Verified all {n_verified} samples bit-for-bit!", flush=True)

    def to_sat_lit(pid: str, val: bool) -> int:
        v = prop_idx[pid] + 1
        return v if val else -v

    base_clauses = [
        [-to_sat_lit(p, v) for p, v in thm.hypotheses] + [to_sat_lit(thm.conclusion[0], thm.conclusion[1])]
        for thm in content.theorems.values()
        if thm.kind == "implication" and thm.status == "lean" and not thm.axioms
    ]
    solver = Glucose4(bootstrap_with=base_clauses)

    # Extract d0_states.bin
    raw_d = data_path.read_bytes()
    _, _, n_base, _, _, _ = struct.unpack_from("<6I", raw_d, 0)
    off = 24
    d0_buf = bytearray(struct.pack("<Q", n_base))
    rec_sz = nw * 8 + 4
    for _ in range(n_base):
        vals = struct.unpack_from(f"<{nw}QI", raw_d, off)
        off += rec_sz
        ws = list(vals[:nw])
        cm = vals[nw]
        ws[nw - 1] = (ws[nw - 1] & last_mask) | ((cm & CM_MASK) << CM_SHIFT)
        d0_buf.extend(struct.pack(f"<{nw}Q", *ws))
    (work_dir / "d0_states.bin").write_bytes(d0_buf)

    th_s = str(threads)
    eng_s, data_s = str(eng), str(data_path)
    _run_cmd([eng_s, data_s, "unary_fix", str(work_dir / "d0_states.bin"), str(work_dir / "d0ufix_states.bin"), th_s])
    _run_cmd([eng_s, data_s, "depth1", str(work_dir / "depth1_states.bin"), th_s])
    _run_cmd([eng_s, data_s, "unary_fix", str(work_dir / "depth1_states.bin"), str(work_dir / "d1ufix_states.bin"), th_s])
    _run_cmd([eng_s, data_s, "enum3", str(work_dir / "d1ufix_states.bin"), str(work_dir / "d1ufix"), th_s])
    sat_filter_prefix(work_dir / "d1ufix", solver, props)

    # Round 2: binary ops on (d0ufix, d0) both directions
    _run_cmd([
        eng_s, data_s, "sieve3",
        str(work_dir / "d0ufix_states.bin"), str(work_dir / "d0_states.bin"),
        str(work_dir / "d1ufix"), str(work_dir / "new_d2.bin"), "1", th_s,
    ])
    _run_cmd([eng_s, data_s, "unary_fix", str(work_dir / "new_d2.bin"), str(work_dir / "new_d2_ufix.bin"), th_s])
    _merge_states(work_dir / "d1ufix_states.bin", work_dir / "new_d2_ufix.bin", work_dir / "r2_states.bin")
    _run_cmd([eng_s, data_s, "enum3", str(work_dir / "r2_states.bin"), str(work_dir / "r2"), th_s])
    c2, c3 = sat_filter_prefix(work_dir / "r2", solver, props)

    cur_r = 2
    cur_frontier = work_dir / "new_d2.bin"
    while True:
        n_front = struct.unpack_from("<Q", cur_frontier.read_bytes(), 0)[0]
        if n_front == 0:
            break
        nxt_new = work_dir / f"new_d{cur_r + 1}.bin"
        _run_cmd([
            eng_s, data_s, "sieve3",
            str(cur_frontier), str(work_dir / "d0_states.bin"),
            str(work_dir / f"r{cur_r}"), str(nxt_new), "1", th_s,
        ])
        n_new = struct.unpack_from("<Q", nxt_new.read_bytes(), 0)[0]
        if n_new == 0:
            break
        ufix = work_dir / f"new_d{cur_r + 1}_ufix.bin"
        _run_cmd([eng_s, data_s, "unary_fix", str(nxt_new), str(ufix), th_s])
        nxt_r = cur_r + 1
        _merge_states(work_dir / f"r{cur_r}_states.bin", ufix, work_dir / f"r{nxt_r}_states.bin")
        _run_cmd([eng_s, data_s, "enum3", str(work_dir / f"r{nxt_r}_states.bin"), str(work_dir / f"r{nxt_r}"), th_s])
        c2, c3 = sat_filter_prefix(work_dir / f"r{nxt_r}", solver, props)
        cur_r = nxt_r
        cur_frontier = nxt_new

    solver.delete()
    result = {
        "final_round": cur_r,
        "final_prefix": f"r{cur_r}",
        "consistent_size2": c2,
        "consistent_size3": c3,
        "elapsed_sec": round(time.perf_counter() - t0, 2),
    }
    (work_dir / "closure_summary.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f"Fixpoint reached at r{cur_r}: size2={c2:,}, size3={c3:,} in {result['elapsed_sec']}s", flush=True)
    return result


def tarjan_scc(n: int, adj: list[list[int]]) -> tuple[int, list[int]]:
    """Iterative Tarjan SCC decomposition returning ``(num_sccs, comp_id)`` in reverse topological order."""
    index = [-1] * n
    lowlink = [0] * n
    on_stack = [False] * n
    tarjan_stack: list[int] = []
    comp_id = [-1] * n
    cur_idx = 0
    num_sccs = 0
    for start in range(n):
        if index[start] != -1:
            continue
        call_stack: list[tuple[int, int]] = [(start, 0)]
        index[start] = lowlink[start] = cur_idx
        cur_idx += 1
        tarjan_stack.append(start)
        on_stack[start] = True
        while call_stack:
            v, ei = call_stack[-1]
            nbrs = adj[v]
            if ei < len(nbrs):
                call_stack[-1] = (v, ei + 1)
                w = nbrs[ei]
                if index[w] == -1:
                    index[w] = lowlink[w] = cur_idx
                    cur_idx += 1
                    tarjan_stack.append(w)
                    on_stack[w] = True
                    call_stack.append((w, 0))
                elif on_stack[w]:
                    if index[w] < lowlink[v]:
                        lowlink[v] = index[w]
            else:
                call_stack.pop()
                if call_stack:
                    parent = call_stack[-1][0]
                    if lowlink[v] < lowlink[parent]:
                        lowlink[parent] = lowlink[v]
                if lowlink[v] == index[v]:
                    cid = num_sccs
                    num_sccs += 1
                    while True:
                        w = tarjan_stack.pop()
                        on_stack[w] = False
                        comp_id[w] = cid
                        if w == v:
                            break
    return num_sccs, comp_id


def condensation_impacts(
    n: int, adj: list[list[int]]
) -> tuple[int, list[int], list[list[int]], list[set[int]], list[set[int]], list[int], list[int]]:
    """Compute Tarjan SCCs and exact weighted transitive closure sizes in both DAG directions."""
    num_sccs, comp_id = tarjan_scc(n, adj)
    scc_members: list[list[int]] = [[] for _ in range(num_sccs)]
    for i, cid in enumerate(comp_id):
        scc_members[cid].append(i)

    dag_out: list[set[int]] = [set() for _ in range(num_sccs)]
    dag_in: list[set[int]] = [set() for _ in range(num_sccs)]
    for u in range(n):
        cu = comp_id[u]
        for v in adj[u]:
            cv = comp_id[v]
            if cu != cv:
                dag_out[cu].add(cv)
                dag_in[cv].add(cu)

    scc_size = [len(m) for m in scc_members]
    multi_mask = sum((1 << i) for i, sz in enumerate(scc_size) if sz > 1)
    down_bits = [0] * num_sccs
    for cu in range(num_sccs):
        b = 1 << cu
        for cv in dag_out[cu]:
            b |= down_bits[cv]
        down_bits[cu] = b
    up_bits = [0] * num_sccs
    for cv in range(num_sccs - 1, -1, -1):
        b = 1 << cv
        for cu in dag_in[cv]:
            b |= up_bits[cu]
        up_bits[cv] = b

    def weighted(b: int) -> int:
        tot = b.bit_count()
        m = b & multi_mask
        while m:
            lsb = m & -m
            tot += scc_size[lsb.bit_length() - 1] - 1
            m ^= lsb
        return tot

    down_nodes = [weighted(b) for b in down_bits]
    up_nodes = [weighted(b) for b in up_bits]
    return num_sccs, comp_id, scc_members, dag_out, dag_in, down_nodes, up_nodes


def pick_domain(prop_ids: list[str]) -> str:
    pset = set(prop_ids)
    if pset & HOMEO_PROPS:
        return "topological-groups" if "admits-topological-group-structure" in pset else "compacta-homogeneity"
    if pset & DIM_HOMOTOPY_PROPS:
        return "continua-dimension"
    if pset & DOMAIN_PROPS:
        return "general-ordered-topology"
    if pset & COMPACT_PROPS:
        return "set-theoretic-topology" if (pset & SET_THEORETIC_PROPS) else "compacta-homogeneity"
    if pset & SET_THEORETIC_PROPS:
        return "set-theoretic-topology"
    return "frontier-mined"


def score_importance(s: dict) -> tuple[int, str]:
    max_imp = max(1, s["down_nodes"], s["up_nodes"])
    min_imp = max(1, min(s["down_nodes"], s["up_nodes"]))
    scc_sz = s["size"]
    base = 55.0 + 3.6 * math.log2(max_imp) + 1.6 * math.log2(min_imp)
    if s["rep_k"] == 2:
        base += 4.5
    if s["rep_main"]:
        base += 4.0
    elif s["has_main_member"]:
        base += 2.0
    if scc_sz >= 5:
        base += min(3.0, math.log2(scc_sz))
    score = int(round(max(55, min(99, base))))
    tier = "S" if score >= 93 else ("A" if score >= 86 else ("B" if score >= 76 else "C"))
    return score, tier


def estimate_difficulty(s: dict) -> tuple[str, str, str]:
    """Estimate logical type and difficulty using the post-#660 calibrated rubric.

    Lessons from PR #660 (1,798 / 4,505 curated-100 resolutions):
    - Size-2 gaps are genuinely resistant (~3% bulk resolution) -> D3/D4.
    - High DAG impact on size-3 triples often signals a single missing space family
      (e.g. rigid trees), not intrinsic hardness -> D2 when co-realizable in a large
      single-space profile cluster or outside core main properties.
    - One-sided conditional witnesses/refutations frequently yield to ZFC constructions
      (80/95 resolved D4s in #660 were ZFC-proved), so only size-2 or non-clustered
      core triples with one-sided evidence are rated D3/D4.
    """
    refs = s["one_sided_ref"]
    wits = s["one_sided_wit"]
    k = s["rep_k"]
    is_main = s["rep_main"]
    profile_cluster = int(s.get("profile_cluster_size", 1))
    has_one_sided = bool(refs or wits)
    ltype = "Type C (Consistency)" if has_one_sided else "Type A (ZFC)"

    if k == 2:
        if is_main or has_one_sided:
            return (
                ltype,
                "D4",
                "Unresolved size-2 pair on core properties (or with one-sided set-theoretic evidence) surviving full operator closure.",
            )
        return (
            ltype,
            "D3",
            "Unresolved size-2 pair surviving full operator closure.",
        )

    if profile_cluster >= 20:
        return (
            ltype,
            "D2",
            f"Size-3 frontier triple co-realizable in a single SAT-consistent profile with {profile_cluster} triples; likely yields to a single construction.",
        )
    if is_main or has_one_sided:
        return (
            ltype,
            "D3",
            "Size-3 frontier triple on core properties (or with one-sided set-theoretic evidence) outside large single-profile bulk clusters.",
        )
    return (
        ltype,
        "D2",
        "Size-3 frontier triple surviving full operator closure; concrete construction or transfer-rule route expected.",
    )


def normalize_nontrivial(
    lits: list[tuple[str, bool]],
    sat_implies,
) -> tuple[list[tuple[str, bool]], list[str]]:
    """Replace a redundant subsingleton-excluding (or empty-excluding) literal with Nontrivial/Nonempty."""
    nt_lit = ("subsingleton", False)
    ne_lit = ("empty-space-property", False)
    norm_lits = list(lits)
    conds: list[str] = []
    for i, lit in enumerate(norm_lits):
        rest = [norm_lits[j] for j in range(len(norm_lits)) if j != i]
        if sat_implies(norm_lits, nt_lit) and sat_implies(rest + [nt_lit], lit):
            return rest, ["nontrivial"]
    for i, lit in enumerate(norm_lits):
        rest = [norm_lits[j] for j in range(len(norm_lits)) if j != i]
        if sat_implies(norm_lits, ne_lit) and sat_implies(rest + [ne_lit], lit):
            return rest, ["nonempty"]
    return norm_lits, conds


def pack_equiv3_queries(
    q2_list: list[tuple[int, int]],
    q3_list: list[tuple[int, int, int]],
    props: list[str],
    solver: Glucose4,
    content: Content,
    meta: dict,
) -> bytes:
    """Pack size-2 and size-3 queries and their propagated ``State`` structs for C ``equiv3``."""
    n_props = len(props)
    prop_idx = {p: i for i, p in enumerate(props)}
    _w, _nw_lits, nw, _lit_last_mask, last_mask = state_layout(n_props)
    n2, n3 = len(q2_list), len(q3_list)
    n = n2 + n3

    cond_names: list[str] = list(meta.get("conds") or sorted(content.conditions))
    cond_sets: list[list[str]] = list(meta.get("condition_sets") or [])
    cond_lookup: dict[frozenset[str], int] = {frozenset(cs): idx for idx, cs in enumerate(cond_sets)}
    cond_triggers: list[tuple[str, int]] = []
    for cid in cond_names:
        cdef = content.conditions.get(cid)
        if cdef is None:
            continue
        for pid, pos in getattr(cdef, "implied_by", ()):
            pi = prop_idx.get(pid)
            if pi is not None:
                cond_triggers.append((cid, (2 * pi) if pos else (2 * pi + 1)))

    def to_sat(lit: int) -> int:
        v = (lit >> 1) + 1
        return v if (lit & 1) == 0 else -v

    buf = bytearray(struct.pack("<3I", n, n2, n3))
    for t in q2_list:
        buf.extend(struct.pack("<2H", *t))
    for t in q3_list:
        buf.extend(struct.pack("<3H", *t))
    for t in (*q2_list, *q3_list):
        assump = [to_sat(lit) for lit in t]
        ok, prop_lits = solver.propagate(assumptions=assump)
        if not ok:
            raise ValueError(f"Query {t} is UNSAT when packing equiv3 states")
        bits = 0
        for sl in prop_lits:
            pidx = abs(sl) - 1
            if 0 <= pidx < n_props:
                bits |= 1 << (2 * pidx if sl > 0 else 2 * pidx + 1)
        implied = {cid for cid, lbit in cond_triggers if (bits >> lbit) & 1}
        if "nontrivial" in implied:
            implied.add("nonempty")
        if cond_lookup:
            cm = cond_lookup.get(frozenset(implied), 0)
        elif len(cond_names) <= 4:
            cm = sum(1 << i for i, cid in enumerate(cond_names) if cid in implied)
        else:
            cm = 0
        ws = int_to_u64s(bits, nw)
        ws[nw - 1] = (ws[nw - 1] & last_mask) | ((cm & CM_MASK) << CM_SHIFT)
        buf.extend(struct.pack(f"<{nw}Q", *ws))
    return bytes(buf)


def run_cluster(
    work_dir: Path,
    preset: str,
    properties: list[str] | None,
    output_json: Path,
    threads: int = 12,
    content: Content | None = None,
) -> dict:
    """Filter two-sided ZFC-independent gaps, compute operator-equivalence SCCs, score, and deduplicate."""
    t0 = time.perf_counter()
    if content is None:
        content = load_content()
    meta = json.loads((work_dir / "meta.json").read_text(encoding="utf-8"))
    summary_p = work_dir / "closure_summary.json"
    if not summary_p.exists():
        raise FileNotFoundError(f"Run 'closure' first to produce {summary_p}")
    cl_summary = json.loads(summary_p.read_text(encoding="utf-8"))
    final_prefix = cl_summary["final_prefix"]

    props: list[str] = meta["props"]
    n_props = len(props)
    prop_idx = {p: i for i, p in enumerate(props)}
    _w, _nw_lits, nw, _lit_last_mask, last_mask = state_layout(n_props)
    main_set = set(content.main_properties)

    if properties:
        selected_set = set(properties)
    elif preset == "curated-100":
        selected_set = main_set | set(CURATED_EXTRA_32)
    elif preset == "main":
        selected_set = main_set
    elif preset == "all":
        selected_set = set(props)
    else:
        raise ValueError(f"Unknown preset: {preset}")
    selected_props = sorted(p for p in selected_set if p in prop_idx)
    in_selected = [props[l >> 1] in selected_set for l in range(2 * n_props)]
    is_main = [props[l >> 1] in main_set for l in range(2 * n_props)]
    lit_names = [props[l >> 1] if not (l & 1) else "~" + props[l >> 1] for l in range(2 * n_props)]

    def to_sat_lit(pid: str, val: bool) -> int:
        v = prop_idx[pid] + 1
        return v if val else -v

    base_clauses = [
        [-to_sat_lit(p, v) for p, v in thm.hypotheses] + [to_sat_lit(thm.conclusion[0], thm.conclusion[1])]
        for thm in content.theorems.values()
        if thm.kind == "implication" and thm.status == "lean" and not thm.axioms
    ]
    solver = Glucose4(bootstrap_with=base_clauses)

    # Build conditional refutation solvers and witness pools
    eng = compile_engine(n_props, max_clause_words=int(meta["max_cw"]), cache_dir=work_dir / "bin")
    data_path = work_dir / "closure_data.bin"
    ref_solvers: dict[str, Glucose4] = {}
    for ax_name, ax_set in CONSISTENT_AXIOM_SETS.items():
        extra = [
            [-to_sat_lit(p, v) for p, v in thm.hypotheses] + [to_sat_lit(thm.conclusion[0], thm.conclusion[1])]
            for thm in content.theorems.values()
            if thm.kind == "implication" and thm.status == "lean" and thm.axioms and set(thm.axioms) <= ax_set
        ]
        if extra:
            ref_solvers[ax_name] = Glucose4(bootstrap_with=base_clauses + extra)

    ind_dir = work_dir / "indep"
    ind_dir.mkdir(parents=True, exist_ok=True)
    wit_lit_idx: dict[str, list[int]] = {}
    for ax_name, ax_set in CONSISTENT_AXIOM_SETS.items():
        buf = bytearray()
        cnt = 0
        for sid, sp in content.spaces.items():
            req = set(space_requirements(content, sid))
            if not req <= ax_set:
                continue
            has_indep = any(v.value == "independent" for v in sp.values.values())
            if not req and not has_indep:
                continue
            row = space_row(content, sid, axioms=ax_set)
            bits = 0
            for pid, val in row.values.items():
                if pid in prop_idx and row.derivations[pid].status == "lean":
                    i = prop_idx[pid]
                    bits |= 1 << (2 * i if val else 2 * i + 1)
            conditions = established_conditions(content, sid)
            if "condition_sets" in meta:
                cm = meta["condition_sets"].index(
                    [cid for cid in meta["conds"] if conditions.get(cid) == "lean"])
            else:
                cm = sum(1 << i for i, cid in enumerate(meta["conds"]) if conditions.get(cid) == "lean")
            ws = int_to_u64s(bits, nw)
            ws[nw - 1] = (ws[nw - 1] & last_mask) | ((cm & CM_MASK) << CM_SHIFT)
            buf.extend(struct.pack(f"<{nw}Q", *ws))
            cnt += 1
        if cnt == 0:
            continue
        in_p = ind_dir / f"{ax_name.replace('/', '_')}_in.bin"
        uf_p = ind_dir / f"{ax_name.replace('/', '_')}_uf.bin"
        in_p.write_bytes(struct.pack("<Q", cnt) + buf)
        subprocess.run([str(eng), str(data_path), "unary_fix", str(in_p), str(uf_p), str(threads)], check=True, stderr=subprocess.DEVNULL)
        raw_u = uf_p.read_bytes()
        n_st = struct.unpack_from("<Q", raw_u, 0)[0]
        lbits = [0] * (2 * n_props)
        for idx in range(n_st):
            ws = struct.unpack_from(f"<{nw}Q", raw_u, 8 + idx * nw * 8)
            st = sum(((ws[k] & last_mask) if k == nw - 1 else ws[k]) << (64 * k) for k in range(nw))
            bit = 1 << idx
            while st:
                lsb = st & -st
                lbits[lsb.bit_length() - 1] |= bit
                st ^= lsb
        wit_lit_idx[ax_name] = lbits

    # Collect genuinely unresolved size-2 and size-3 assignments in selected_set
    items: list[dict] = []
    q2_list: list[tuple[int, int]] = []
    q3_list: list[tuple[int, int, int]] = []
    indep_filtered = 0
    for k in (2, 3):
        raw = (work_dir / f"{final_prefix}_cons{k}.bin").read_bytes()
        fmt = "<" + "H" * k
        for t in struct.iter_unpack(fmt, raw):
            if not all(in_selected[l] for l in t):
                continue
            assump = [to_sat_lit(props[l >> 1], not (l & 1)) for l in t]
            ref_by = next((rn for rn, s in ref_solvers.items() if not s.solve(assumptions=assump)), None)
            if k == 2:
                wit_by = next((wn for wn, lb in wit_lit_idx.items() if lb[t[0]] & lb[t[1]]), None)
            else:
                wit_by = next((wn for wn, lb in wit_lit_idx.items() if lb[t[0]] & lb[t[1]] & lb[t[2]]), None)
            if ref_by and wit_by:
                indep_filtered += 1
                continue
            if k == 2:
                q2_list.append(t)
            else:
                q3_list.append(t)
            items.append({
                "k": k, "lits": list(t), "ref_by": ref_by, "wit_by": wit_by,
                "main": all(is_main[l] for l in t),
            })

    for s in ref_solvers.values():
        s.delete()

    # Write queries.bin (with packed propagated State structs) and run C engine equiv3
    n2, n3 = len(q2_list), len(q3_list)
    n = n2 + n3
    q_path = work_dir / "queries.bin"
    e_path = work_dir / "edges.bin"
    q_path.write_bytes(pack_equiv3_queries(q2_list, q3_list, props, solver, content, meta))

    _run_cmd([
        str(eng), str(data_path), "equiv3",
        str(q_path), str(e_path), str(threads),
    ])

    raw_e = e_path.read_bytes()
    nq_chk, n_edges = struct.unpack_from("<IQ", raw_e, 0)
    assert nq_chk == n
    adj: list[list[int]] = [[] for _ in range(n)]
    for u, v in struct.iter_unpack("<II", raw_e[12:]):
        adj[u].append(v)

    num_sccs, _comp_id, scc_members, dag_out, dag_in, down_nodes, up_nodes = condensation_impacts(n, adj)

    # Deduplicate against catalogue.json
    cat_raw = json.loads(DEFAULT_CATALOGUE_PATH.read_text(encoding="utf-8"))
    short_name_to_opid = {
        str(p.get("lean_name", "")).rsplit(".", 1)[-1]: str(p.get("id", ""))
        for p in cat_raw.get("problems", ())
        if p.get("lean_name")
    }
    expressions = {" ".join(_expr(content, pid, "X").split()): pid for pid, prop in content.properties.items() if prop.lean}
    prop_head_to_id: dict[str, str] = dict(_OPEN_PROBLEMS_LEAN_ALIASES)
    for pid, prop in content.properties.items():
        if not prop.lean:
            continue
        head = prop.lean.split()[0].lstrip("(")
        short_head = head.rsplit(".", 1)[-1]
        if short_head and short_head not in ("∃", "∀", "¬", "Cardinal.mk"):
            prop_head_to_id.setdefault(head, pid)
            prop_head_to_id.setdefault(short_head, pid)

    def closure_bits(lits_pairs: list[tuple[str, bool]]) -> int | None:
        assump = [to_sat_lit(p, v) for p, v in lits_pairs if p in prop_idx]
        if len(assump) != len(lits_pairs):
            return None
        ok, prop_lits = solver.propagate(assumptions=assump)
        if not ok:
            return None
        bits = 0
        for sl in prop_lits:
            pidx = abs(sl) - 1
            if pidx < n_props:
                bits |= 1 << (2 * pidx if sl > 0 else 2 * pidx + 1)
        return bits

    skip_files = {"Definitions.lean", "DefinitionsExt.lean", "Links.lean", "Solutions.lean"}
    existing_by_exact: dict[frozenset[tuple[str, bool]], str] = {}
    existing_by_cl: dict[int, list[tuple[str, tuple[tuple[str, bool], ...]]]] = {}
    lean_files = sorted(OP_DIR.glob("*.lean")) + sorted(SHARD_DIR.glob("*.lean"))
    for lf in lean_files:
        if lf.name in skip_files:
            continue
        for short_name, body in _parse_frontier_lean_defs(lf):
            q = _extract_query_from_lean_body(expressions, body, prop_head_to_id)
            if q is None:
                continue
            op_id = short_name_to_opid.get(short_name, short_name)
            existing_by_exact.setdefault(frozenset(q), op_id)
            cb = closure_bits(list(q))
            if cb is not None:
                existing_by_cl.setdefault(cb, []).append((op_id, q))

    def rep_key(idx: int) -> tuple:
        it = items[idx]
        lits = it["lits"]
        n_main = sum(1 for l in lits if props[l >> 1] in main_set)
        n_neg = sum(1 for l in lits if (l & 1) == 1)
        return (it["k"], -n_main, n_neg, tuple(lit_names[l] for l in sorted(lits)))

    tier_counts: Counter[str] = Counter()
    diff_counts: Counter[str] = Counter()
    type_counts: Counter[str] = Counter()
    domain_counts: Counter[str] = Counter()
    size_hist: Counter[int] = Counter()
    dup_exact = dup_sat = 0
    candidates = []

    for cid in range(num_sccs):
        members = scc_members[cid]
        size_hist[len(members)] += 1
        matched_id = match_kind = None
        for m in members:
            pairs = [(props[l >> 1], (l & 1) == 0) for l in items[m]["lits"]]
            fs = frozenset(pairs)
            if fs in existing_by_exact:
                matched_id, match_kind = existing_by_exact[fs], "exact"
                break
            cb = closure_bits(pairs)
            if cb is not None and cb in existing_by_cl:
                assump1 = [to_sat_lit(p, v) for p, v in pairs]
                for op_id, eq in existing_by_cl[cb]:
                    if all(not solver.solve(assumptions=assump1 + [-to_sat_lit(p, v)]) for p, v in eq):
                        assump2 = [to_sat_lit(p, v) for p, v in eq]
                        if all(not solver.solve(assumptions=assump2 + [-to_sat_lit(p, v)]) for p, v in pairs):
                            matched_id, match_kind = op_id, "sat"
                            break
                if matched_id:
                    break
        if matched_id:
            if match_kind == "exact":
                dup_exact += 1
            else:
                dup_sat += 1
            continue

        rep_idx = min(members, key=rep_key)
        rep = items[rep_idx]
        rep_lits = sorted(rep["lits"])
        prop_ids = [props[l >> 1] for l in rep_lits]
        s_info = {
            "size": len(members),
            "rep_k": rep["k"],
            "rep_main": rep["main"],
            "has_main_member": any(items[m]["main"] for m in members),
            "down_nodes": down_nodes[cid],
            "up_nodes": up_nodes[cid],
            "one_sided_ref": sorted({items[m]["ref_by"] for m in members if items[m]["ref_by"]}),
            "one_sided_wit": sorted({items[m]["wit_by"] for m in members if items[m]["wit_by"]}),
        }
        score, tier = score_importance(s_info)
        ltype, diff, diff_reason = estimate_difficulty(s_info)
        dom = pick_domain(prop_ids)
        tier_counts[tier] += 1
        diff_counts[diff] += 1
        type_counts[ltype] += 1
        domain_counts[dom] += 1
        candidates.append({
            "cid": cid,
            "rep_names": [lit_names[l] for l in rep_lits],
            "rep_k": rep["k"],
            "rep_main": rep["main"],
            "scc_size": len(members),
            "exist_impact": down_nodes[cid],
            "refute_impact": up_nodes[cid],
            "in_deg": len(dag_in[cid]),
            "out_deg": len(dag_out[cid]),
            "importance_score": score,
            "tier": tier,
            "difficulty": diff,
            "logical_type": ltype,
            "domain": dom,
            "domain_label": DOMAIN_LABELS[dom],
            "difficulty_reason": diff_reason,
            "one_sided_ref": s_info["one_sided_ref"],
            "one_sided_wit": s_info["one_sided_wit"],
        })

    solver.delete()
    candidates.sort(
        key=lambda x: (-x["importance_score"], -max(x["exist_impact"], x["refute_impact"]), x["rep_k"], x["rep_names"])
    )
    summary = {
        "preset": preset,
        "selected_properties": selected_props,
        "two_sided_zfc_independent_filtered": indep_filtered,
        "total_genuinely_unresolved_size_le_3": n,
        "size_2_genuinely_unresolved": n2,
        "size_3_genuinely_unresolved": n3,
        "n_edges": n_edges,
        "total_sccs": num_sccs,
        "singletons": size_hist[1],
        "non_singletons": num_sccs - size_hist[1],
        "already_in_catalogue_exact": dup_exact,
        "already_in_catalogue_sat": dup_sat,
        "new_candidates": len(candidates),
        "tiers": dict(tier_counts),
        "difficulties": dict(diff_counts),
        "logical_types": dict(type_counts),
        "domains": dict(domain_counts),
    }
    output_json.parent.mkdir(parents=True, exist_ok=True)
    output_json.write_text(json.dumps({"summary": summary, "candidates": candidates}, indent=2) + "\n", encoding="utf-8")
    print(
        f"Clustered {n:,} gaps ({n2:,} size-2, {n3:,} size-3; {indep_filtered:,} two-sided independent) "
        f"-> {num_sccs:,} SCCs -> {len(candidates):,} net-new candidates in {time.perf_counter() - t0:.2f}s -> {output_json}",
        flush=True,
    )
    return summary


def _fmt_prop_phrase(content: Content, pid: str, val: bool) -> str:
    prop = content.properties[pid]
    forms = getattr(prop, "forms", None)
    if val:
        pred = getattr(forms, "predicate", None) if forms is not None else None
        return str(pred) if pred else f"is {prop.name.lower()}"
    neg = getattr(forms, "negation", None) if forms is not None else None
    return str(neg) if neg else f"is not {prop.name.lower()}"


def _fmt_prop_short(content: Content, pid: str, val: bool) -> str:
    prop = content.properties[pid]
    name = prop.name
    if (
        name
        and name[0].isupper()
        and not (
            len(name) >= 2
            and (name[1].isupper() or name[1].isdigit() or name[1] in ("-", "₀", "₁", "₂", "₃", "₄", "₅", "_"))
        )
        and not name.startswith(
            ("Baire", "Hausdorff", "Lindel", "Urysohn", "Fréchet", "Alexandrov", "Noetherian", "Corson", "Stone")
        )
    ):
        name = name[0].lower() + name[1:]
    return name if val else f"not {name}"


def _join_and(parts: list[str]) -> str:
    if len(parts) == 1:
        return parts[0]
    if len(parts) == 2:
        return f"{parts[0]} and {parts[1]}"
    return ", ".join(parts[:-1]) + f", and {parts[-1]}"


def _wrap_doc(text: str, width: int = 96) -> str:
    lines = textwrap.wrap(text, width=width, break_long_words=False, break_on_hyphens=False)
    if not lines:
        return "/-- Frontier-mined open problem. -/"
    if len(lines) == 1 and len(f"/-- {lines[0]} -/") <= 100:
        return f"/-- {lines[0]} -/"
    out = [f"/-- {lines[0]}"]
    out.extend(lines[1:-1])
    if len(lines[-1]) + 3 <= 100:
        out.append(f"{lines[-1]} -/")
    else:
        out.append(lines[-1])
        out.append("-/")
    return "\n".join(out)


def _canonical_lit_expr(content: Content, pid: str, val: bool) -> str:
    """Return the canonical literal expression matching ``reconstruction.targets`` verbatim."""
    return compact(synthesize_existence_prop(content, [(pid, val)])).removeprefix(EXISTS)


def run_admit(
    candidates_path: Path,
    shards: int = 8,
    shard_prefix: str = "Curated100Shard",
    def_prefix: str = "Curated100Frontier",
    dry_run: bool = False,
    content: Content | None = None,
) -> dict:
    """Admit clustered SCC candidates into sharded Lean ``FrontierMined`` files and ``catalogue.json``."""
    if content is None:
        content = load_content()
    ref = Refutations(content, frozenset())
    idx = ExistingOpenProblemsIndex(content, DEFAULT_CATALOGUE_PATH, DEFAULT_FRONTIER_LEAN)
    data = json.loads(candidates_path.read_text(encoding="utf-8"))
    raw_cands = data["candidates"]

    def sat_implies(assump_lits: list[tuple[str, bool]], target_lit: tuple[str, bool]) -> bool:
        return ref.refute(assump_lits + [(target_lit[0], not target_lit[1])]) is not None

    seen_norm: set[tuple[tuple[tuple[str, bool], ...], tuple[str, ...]]] = set()
    admitted_items: list[dict] = []
    skipped_existing = skipped_post_norm_dup = normalized_nt = normalized_ne = 0

    for cand in raw_cands:
        lits = [(n[1:], False) if n.startswith("~") else (n, True) for n in cand["rep_names"]]
        if idx.query_already_covered(lits, ref) is not None:
            skipped_existing += 1
            continue
        norm_lits, conds = normalize_nontrivial(lits, sat_implies)
        if "nontrivial" in conds:
            normalized_nt += 1
        elif "nonempty" in conds:
            normalized_ne += 1
        key = (tuple(sorted(norm_lits)), tuple(sorted(conds)))
        if key in seen_norm:
            skipped_post_norm_dup += 1
            continue
        seen_norm.add(key)
        admitted_items.append({
            "cand": cand,
            "lits": sorted(norm_lits, key=lambda x: (not x[1], x[0])),
            "conds": sorted(conds),
        })

    ref.close()
    stats = {
        "raw": len(raw_cands),
        "skipped_existing": skipped_existing,
        "normalized_nontrivial": normalized_nt,
        "normalized_nonempty": normalized_ne,
        "skipped_post_norm_dup": skipped_post_norm_dup,
        "admitted": len(admitted_items),
        "dry_run": dry_run,
    }
    print(
        f"Raw={stats['raw']}, skipped_existing={skipped_existing}, "
        f"normalized_nt={normalized_nt}, normalized_ne={normalized_ne}, "
        f"skipped_post_norm_dup={skipped_post_norm_dup}, final_admit={len(admitted_items)}",
        flush=True,
    )
    if dry_run or not admitted_items:
        return stats

    cat_data = json.loads(DEFAULT_CATALOGUE_PATH.read_text(encoding="utf-8"))
    problems: list[dict] = list(cat_data["problems"])
    max_id_num = max(
        int(m.group(1))
        for p in problems
        if (m := re.match(r"^TBE-OP-(\d+)$", str(p.get("id") or "")))
    )
    max_rank = max(int(p.get("rank") or 0) for p in problems)
    existing_short_names = set(idx.existing_short_names)

    all_pids = sorted({pid for item in admitted_items for pid, _ in item["lits"]})
    all_expr_text = "\n".join(_lit(content, pid, True, "X") for pid in all_pids)
    needed_mods = set(needed_hand_written_modules(all_expr_text, LEAN_DIR))
    import_lines = ["public import TopologyByExample.OpenProblems.Definitions"]
    for mod in sorted(needed_mods):
        if mod != "TopologyByExample.OpenProblems.Definitions":
            import_lines.append(f"public import {mod}")

    shard_size = math.ceil(len(admitted_items) / max(1, shards))
    new_cat_entries: list[dict] = []
    shard_modules: list[str] = []
    # Shards are ordinary source once admitted. Always allocate fresh names.
    shard_pattern = re.compile(re.escape(shard_prefix) + r"(\d+)")
    existing_numbers = (int(m[1]) for p in SHARD_DIR.glob("*.lean") if (m := shard_pattern.fullmatch(p.stem)))
    next_shard = 1 + max(existing_numbers, default=0)
    new_sources: dict[Path, str] = {}
    next_id_num = max_id_num + 1
    next_rank = max_rank + 1

    for s_idx in range(max(1, shards)):
        chunk = admitted_items[s_idx * shard_size : (s_idx + 1) * shard_size]
        if not chunk:
            continue
        shard_num = next_shard + s_idx
        mod_short = f"{shard_prefix}{shard_num:02d}"
        mod_full = f"{FRONTIER_NAMESPACE}.{mod_short}"
        shard_modules.append(mod_full)
        shard_path = SHARD_DIR / f"{mod_short}.lean"
        shard_rel = shard_path.relative_to(REPO_ROOT).as_posix()

        header_lines = [
            "/-",
            "Copyright (c) 2026 David R. MacIver. All rights reserved.",
            "Released under Apache 2.0 license as described in the file LICENSE.",
            "Authors: David R. MacIver",
            "-/",
            "module",
            "",
            *import_lines,
            "",
            "/-!",
            f"# Frontier size ≤ 3 open problems ({mod_short})",
            "",
            "Equivalence-class representatives of minimal unwitnessed partial assignments of",
            "size ≤ 3 surviving full operator closure and two-sided ZFC-independence filtering.",
            "",
            "This file was written by Gemini (Google's AI model) working under the direction of",
            "David R. MacIver, who reviews it and is responsible for it.",
            "-/",
            "",
            "@[expose] public section",
            "",
            "open Set Filter Topology TopologicalSpace",
            "open TopologyByExample.CardinalCharacteristics TopologyByExample.SetTheory",
            "open TopologyByExample.OpenProblems",
            "open scoped Cardinal",
            "",
            "namespace TopologyByExample.OpenProblems.FrontierMined",
            "",
        ]
        prefix = "\n".join(header_lines) + "\n"

        for item in chunk:
            cand = item["cand"]
            lits = item["lits"]
            conds = item["conds"]
            prob_id = f"TBE-OP-{next_id_num:04d}"
            short_name = f"{def_prefix}{next_id_num:04d}"
            while short_name in existing_short_names:
                short_name += "A"
            existing_short_names.add(short_name)

            short_parts = [_fmt_prop_short(content, p, v) for p, v in lits]
            pred_parts = [_fmt_prop_phrase(content, p, v) for p, v in lits]
            if "nontrivial" in conds:
                title = f"Nontrivial space: {', '.join(short_parts)}"
                prose = f"Does there exist a nontrivial topological space that {_join_and(pred_parts)}?"
                standing = ["Nontrivial topological space"]
            elif "nonempty" in conds:
                title = f"Nonempty space: {', '.join(short_parts)}"
                prose = f"Does there exist a nonempty topological space that {_join_and(pred_parts)}?"
                standing = ["Nonempty topological space"]
            else:
                title = f"Space: {', '.join(short_parts)}"
                prose = f"Does there exist a topological space that {_join_and(pred_parts)}?"
                standing = ["Arbitrary topological space"]

            conj_terms: list[str] = []
            if "nontrivial" in conds:
                conj_terms.append("Nontrivial X")
            if "nonempty" in conds:
                conj_terms.append("Nonempty X")
            for p, v in lits:
                conj_terms.append(_canonical_lit_expr(content, p, v))

            body_lines = ["  ∃ (X : Type) (_ : TopologicalSpace X),"]
            for j, term in enumerate(conj_terms):
                suffix = " ∧" if j < len(conj_terms) - 1 else ""
                line = f"    {term}{suffix}"
                if len(line) <= 100:
                    body_lines.append(line)
                else:
                    body_lines.extend(
                        textwrap.wrap(
                            f"{term}{suffix}",
                            width=94,
                            initial_indent="    ",
                            subsequent_indent="      ",
                            break_long_words=False,
                            break_on_hyphens=False,
                        )
                    )

            doc = _wrap_doc(f"{prob_id}: {title}. {prose}")
            block = f"{doc}\ndef {short_name} : Prop :=\n" + "\n".join(body_lines) + "\n"
            def_offset = next(k for k, ln in enumerate(block.splitlines()) if ln.startswith(f"def {short_name} "))
            lean_line = prefix.count("\n") + 1 + def_offset
            prefix += block + "\n"

            dom = str(cand["domain"]) if str(cand["domain"]) in DOMAIN_LABELS else "frontier-mined"
            status_notes = (
                f"Frontier size <= 3 SCC representative (SCC size {int(cand['scc_size'])}, "
                f"existence impact {int(cand['exist_impact'])}, refutation impact {int(cand['refute_impact'])}). "
                "Survives full ZFC SAT theory, operator closure, and two-sided ZFC-independence filtering."
            )
            if "nontrivial" in conds:
                status_notes += " Normalized by replacing a subsingleton-excluding literal with Nontrivial X."
            elif "nonempty" in conds:
                status_notes += " Normalized by replacing an empty-excluding literal with Nonempty X."

            entry = {
                "lean_name": f"{FRONTIER_NAMESPACE}.{short_name}",
                "lean_module": mod_full,
                "lean_file": shard_rel,
                "lean_line": lean_line,
                "wave": "Core",
                "title": title,
                "domain": dom,
                "domain_label": DOMAIN_LABELS[dom],
                "provenance": "frontier-mined",
                "logical_type": str(cand["logical_type"]),
                "importance_score": int(cand["importance_score"]),
                "tier": str(cand["tier"]),
                "statement_prose": prose,
                "standing_assumptions": standing,
                "origin_authors": ["Topology by Example Frontier"],
                "source_id": "steen-seebach-2e",
                "locator": f"Frontier size <= 3, SCC #{cand['cid']}",
                "axioms_or_forcing_note": "",
                "status_notes": status_notes,
                "difficulty": str(cand["difficulty"]),
                "difficulty_reason": str(cand["difficulty_reason"]),
                "rank": next_rank,
                "id": prob_id,
            }
            validate_difficulty(entry)
            new_cat_entries.append(entry)
            next_id_num += 1
            next_rank += 1

        prefix += "end TopologyByExample.OpenProblems.FrontierMined\n"
        new_sources[shard_path] = prefix

    root_text = OPEN_PROBLEMS_ROOT.read_text(encoding="utf-8")
    anchor = "public import TopologyByExample.OpenProblems.FrontierMined.Admissions"
    if anchor not in root_text:
        raise RuntimeError(f"Could not find {anchor!r} in {OPEN_PROBLEMS_ROOT}")
    for path, source in new_sources.items():
        with path.open("x", encoding="utf-8") as stream:
            stream.write(source)
        print(f"Wrote {path.relative_to(REPO_ROOT)}", flush=True)
    new_root_imports = [f"public import {m}" for m in shard_modules if f"public import {m}" not in root_text]
    if new_root_imports:
        root_text = root_text.replace(anchor, anchor + "\n" + "\n".join(new_root_imports), 1)
        OPEN_PROBLEMS_ROOT.write_text(root_text, encoding="utf-8")

    all_problems = problems + new_cat_entries
    cat_data["problems"] = all_problems
    cat_data["total_problems"] = len(all_problems)
    cat_data["total_modules"] = len({p["lean_module"] for p in all_problems})
    cat_data["generated"] = date.today().isoformat()
    cat_data["summary"] = _recompute_catalogue_summary(all_problems)
    DEFAULT_CATALOGUE_PATH.write_text(json.dumps(cat_data, indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
    return stats


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="cmd", required=True)

    p_exp = sub.add_parser("export", help="Export compiled base spaces and operator programs for C engine")
    p_exp.add_argument("--work-dir", type=Path, default=REPO_ROOT / "work" / "frontier" / "closure")

    p_cl = sub.add_parser("closure", help="Verify C engine and run deep operator closure + SAT filtering")
    p_cl.add_argument("--work-dir", type=Path, default=REPO_ROOT / "work" / "frontier" / "closure")
    p_cl.add_argument("--threads", type=int, default=os.cpu_count() or 8)

    p_cu = sub.add_parser("cluster", help="Compute operator-equivalence SCCs, impact scores, and deduplicate")
    p_cu.add_argument("--work-dir", type=Path, default=REPO_ROOT / "work" / "frontier" / "closure")
    p_cu.add_argument("--preset", choices=("curated-100", "main", "all"), default="curated-100")
    p_cu.add_argument("--properties", type=str, default=None, help="Comma-separated property IDs (overrides --preset)")
    p_cu.add_argument("--out", type=Path, default=REPO_ROOT / "work" / "frontier" / "scc-candidates.json")
    p_cu.add_argument("--threads", type=int, default=os.cpu_count() or 8)

    p_ad = sub.add_parser("admit", help="Admit clustered SCC candidates into Lean shards and catalogue.json")
    p_ad.add_argument("--candidates", type=Path, required=True)
    p_ad.add_argument("--shards", type=int, default=8)
    p_ad.add_argument("--shard-prefix", type=str, default="Curated100Shard")
    p_ad.add_argument("--def-prefix", type=str, default="Curated100Frontier")
    p_ad.add_argument("--dry-run", action="store_true")

    args = parser.parse_args(argv)
    if args.cmd == "export":
        export_closure_data(load_content(), args.work_dir)
    elif args.cmd == "closure":
        run_closure(args.work_dir, threads=args.threads)
    elif args.cmd == "cluster":
        props = [p.strip() for p in args.properties.split(",") if p.strip()] if args.properties else None
        run_cluster(args.work_dir, preset=args.preset, properties=props, output_json=args.out, threads=args.threads)
    elif args.cmd == "admit":
        run_admit(
            args.candidates,
            shards=args.shards,
            shard_prefix=args.shard_prefix,
            def_prefix=args.def_prefix,
            dry_run=args.dry_run,
        )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
