# /// script
# requires-python = ">=3.11"
# dependencies = ["numpy==2.3.5", "scipy==1.17.0", "scikit-learn==1.8.0"]
# ///
"""Fit the frontier selector on blinded attempts, or assess it on a fresh draw.

Input items and ratings are JSON arrays keyed by blind_id. Each rating has an
answer (YES, NO, INDEPENDENT or UNSOLVED). For the release audit, pass the
locked ratings (including immediate booleans) and the separate verify-answers
output via audit --verification. Keep the original answers even when Lean
rejects a proof. For earlier runs with combined ratings, verified is a boolean.

For a draw, --items may also name an unpacked release directory. In that
case --pool and --model-json reconstruct the scores in release order.

For a subsequent fit, --prior takes a model projected to the current
library. This mode uses only first attempts as labels for the update.
With --forward-calibration, order items by pilot, earliest first.
"""
from __future__ import annotations

import argparse
from collections import Counter
import json
import math
import random
from pathlib import Path
import subprocess
import tempfile

NUMERIC = ["n:ar", "n:cs", "n:cp", "n:cn"]
QUINTILES = 5
READERS = 3
PER_READER_PER_QUINTILE = 8


def read(path):
    return json.loads(path.read_text(encoding="utf-8"))


def draw(args, portfolio):
    """Stratify the frozen release, then mask scores, ranks and diagnostics."""
    if not portfolio["zero_shadow"] or portfolio["metrics"]["comparable_pairs"]:
        raise ValueError("expected a frozen zero-shadow antichain")
    kb = read(args.kb)
    if kb["fingerprint"] != portfolio["kb_fingerprint"]:
        raise ValueError("input fingerprint mismatch")
    draw_rows(args, portfolio["items"], kb, read(args.metadata))


def draw_release(args):
    """Reconstruct the same draw without the private screening intermediates."""
    cmd = [
        args.binary, "score-release", "--dir", args.items, "--pool", args.pool,
        "--model-json", args.model_json,
    ]
    if args.holdout:
        cmd.extend(["--holdout", args.holdout])
    raw = subprocess.check_output(cmd)
    kb = read(args.kb)
    if read(args.items / "manifest.json")["kb_fingerprint"] != kb["fingerprint"]:
        raise ValueError("input fingerprint mismatch")
    meta = {p["id"]: p for p in read(args.items / "properties.json")}
    draw_rows(args, json.loads(raw), kb, meta)


def draw_rows(args, rows, kb, meta):
    # Retain replay of the 10,000-question prerelease trial.
    if (len(rows) not in (1_000, 10_000) or len({frozenset(r["lits"]) for r in rows}) != len(rows)
            or any(type(r["order_rank"]) is not int or r["order_rank"] != i
                   for i, r in enumerate(rows, 1))):
        raise ValueError("expected 1,000 or 10,000 distinct questions in release order")
    if not all(0 < row["p_strict_unsolved"] < 1 for row in rows):
        raise ValueError("expected a score on every item")
    prop_ids = [p["id"] for p in kb["properties"]]
    for row in rows:
        lits = row["lits"]
        if (not 2 <= len(lits) <= 6
                or any(type(lit) is not int or not 0 <= lit < 2 * len(prop_ids) for lit in lits)
                or len({lit // 2 for lit in lits}) != len(lits)):
            raise ValueError("invalid property codes in portfolio")
    # The public dataset can include individual development questions. Keep
    # all of them out of the estimate, including when replaying the draw
    # from an archive without the private attempts or their answers.
    policy = read(args.holdout) if args.holdout else {}
    exposed = policy.get("only_as_written", []) if isinstance(policy, dict) else []
    if any(not q or any(type(lit) is not int or not 0 <= lit < 2 * len(prop_ids) for lit in q)
           or len({lit // 2 for lit in q}) != len(q) for q in exposed):
        raise ValueError("invalid development question")
    seen = set(map(frozenset, exposed))
    ordered = sorted((r for r in rows if frozenset(r["lits"]) not in seen),
                     key=lambda r: r["p_strict_unsolved"])
    rng = random.Random(args.seed)
    size, remainder = divmod(len(ordered), QUINTILES)
    if size < READERS * PER_READER_PER_QUINTILE:
        raise ValueError("too few fresh questions for the validation draw")
    if remainder:
        # Uniform thinning gives every fresh question the same inclusion
        # probability even when their number is not a multiple of five.
        skip = set(rng.sample(range(len(ordered)), remainder))
        ordered = [row for i, row in enumerate(ordered) if i not in skip]
    sample = []
    for s in range(QUINTILES):
        stratum = ordered[s * size:(s + 1) * size]
        for j, row in enumerate(rng.sample(stratum, READERS * PER_READER_PER_QUINTILE)):
            sample.append((s, j % READERS, row))
    rng.shuffle(sample)
    key = []
    batches = [[] for _ in range(READERS)]
    for bid, (s, reader, row) in enumerate(sample, 1):
        lits = [("~" if lit % 2 else "") + prop_ids[lit // 2] for lit in row["lits"]]
        key.append(dict(blind_id=bid, stratum=s, reader=reader + 1, literals=lits,
                        order_rank=row["order_rank"], lits=row["lits"],
                        p_strict_unsolved=row["p_strict_unsolved"]))
        batches[reader].append(dict(blind_id=bid, literals=lits))
    args.out.mkdir(parents=True, exist_ok=False)
    for i, batch in enumerate(batches, 1):
        folder = args.out / f"reader-{i}"
        folder.mkdir()
        used = {lit.removeprefix("~") for row in batch for lit in row["literals"]}
        glossary = {pid: {k: meta[pid][k] for k in ("name", "definition_prose", "lean_expr")}
                    for pid in sorted(used)}
        (folder / "definitions.json").write_text(json.dumps(glossary, indent=2, ensure_ascii=False) + "\n")
        (folder / "items.jsonl").write_text("".join(json.dumps(r) + "\n" for r in batch))
    (args.out / "key.json").write_text(json.dumps(key, indent=2) + "\n")


def in_draw_order(items, ratings):
    """Require a bijection, even when the files came from different readers."""
    by_id = {r["blind_id"]: r for r in ratings}
    if (any(type(row["blind_id"]) is not int for row in (*items, *ratings))
            or len(set(row["blind_id"] for row in items)) != len(items)
            or len(by_id) != len(ratings) or set(by_id) != {row["blind_id"] for row in items}):
        raise ValueError("expected exactly one rating for each blind ID")
    return [by_id[item["blind_id"]] for item in items]


def outcomes(items, ratings, verification=None):
    rows = in_draw_order(items, ratings)
    if any(r["answer"] not in {"YES", "NO", "INDEPENDENT", "UNSOLVED"} for r in rows):
        raise ValueError("unknown answer")
    labels = {"strict_solve": [r["answer"] != "UNSOLVED" for r in rows]}
    if verification is not None:
        checks = in_draw_order(items, verification)
        for row, check in zip(rows, checks, strict=True):
            if row["answer"] != check["answer"]:
                raise ValueError("proof submission changed the original answer")
            if (type(row.get("immediate")) is not bool
                    or type(check.get("proof_supplied")) is not bool
                    or type(check.get("verified")) is not bool):
                raise ValueError("expected explicit immediate, proof_supplied and verified booleans")
            if ((check["verified"] and not check["proof_supplied"])
                    or (row["answer"] == "UNSOLVED" and (row["immediate"] or check["proof_supplied"]))):
                raise ValueError("inconsistent response or proof status")
        labels["immediate"] = [r["immediate"] for r in rows]
        labels["proof_supplied"] = [r["proof_supplied"] for r in checks]
        labels["answer"] = [r["answer"] for r in rows]
        # Only the checker supplies the verdict. A first-attempt file cannot award credit.
        rows = checks
    if any("verified" in r for r in rows):
        if any(type(r.get("verified")) is not bool for r in rows):
            raise ValueError("verified must be supplied as a boolean for every rating or omitted")
        labels["verified_solve"] = [r["verified"] for r in rows]
        if any(r["verified"] and r["answer"] == "UNSOLVED" for r in rows):
            raise ValueError("an unsolved item cannot have a verified answer")
    return labels


def audit_counts(labels, indices):
    """Count missing and rejected proofs only among proposed answers."""
    answers = Counter(labels["answer"][i] for i in indices)
    proposed = len(indices) - answers["UNSOLVED"]
    submitted = sum(labels["proof_supplied"][i] for i in indices)
    accepted = sum(labels["verified_solve"][i] for i in indices)
    return {
        "yes": answers["YES"],
        "no": answers["NO"],
        "independent": answers["INDEPENDENT"],
        "immediate": sum(labels["immediate"][i] for i in indices),
        "missing_proof": proposed - submitted,
        "rejected_proof": submitted - accepted,
    }


def features(prop_ids, queries, closures):
    """Use exactly the literal encoding and closure counters of score.rs."""
    import numpy as np

    n = 2 * len(prop_ids)
    names = [f"{kind}:{sign}{p}" for kind in ("r", "c") for p in prop_ids for sign in "+-"]
    x = np.zeros((len(queries), 2 * n + len(NUMERIC)))
    for i, (raw, closed) in enumerate(zip(queries, closures, strict=True)):
        if (closed is None or not set(raw) <= set(closed)
                or any(l < 0 or l >= n for l in closed)
                or len({l // 2 for l in raw}) != len(raw)
                or len({l // 2 for l in closed}) != len(closed)):
            raise ValueError(f"inconsistent training item {i}")
        x[i, raw] = 1
        x[i, [n + l for l in closed]] = 1
        neg = sum(l % 2 for l in closed)
        x[i, -4:] = len(raw), len(closed), len(closed) - neg, neg
    return names + NUMERIC, x


def standardize(x):
    mean = x[:, -4:].mean(axis=0)
    std = x[:, -4:].std(axis=0)
    std[std < 1e-12] = 1
    return mean, std


def scaled(x, stats):
    mean, std = stats
    out = x.copy()
    out[:, -4:] = (out[:, -4:] - mean) / std
    return out


def platt(logits, labels):
    from sklearn.linear_model import LogisticRegression

    # A positive slope preserves the order. A reversed or flat calibration is
    # evidence against using this predictor to prioritise questions.
    model = LogisticRegression(C=1.0).fit(logits[:, None], labels)
    return float(model.coef_[0, 0]), float(model.intercept_[0])


def fit_head(names, x, y, seed):
    import numpy as np
    from sklearn.linear_model import LogisticRegression
    from sklearn.metrics import roc_auc_score
    from sklearn.model_selection import StratifiedKFold

    y = np.asarray(y)
    if min(y.sum(), (~y).sum()) < 5:
        raise ValueError("need at least five observations of each outcome")
    logits = np.empty(len(y))
    fit = LogisticRegression(C=0.1, max_iter=1000, tol=1e-8)
    for train, test in StratifiedKFold(5, shuffle=True, random_state=seed).split(x, y):
        stats = standardize(x[train])
        fit.fit(scaled(x[train], stats), y[train])
        logits[test] = fit.decision_function(scaled(x[test], stats))
    slope, bias = platt(logits, y)
    if slope <= 0:
        raise ValueError("no positive calibration slope in held-out folds")
    fit.fit(scaled(x, standardize(x)), y)
    weights = {name: float(w * slope) for name, w in zip(names, fit.coef_[0], strict=True) if w}
    return {
        "intercept": float(bias + slope * fit.intercept_[0]),
        "weights": weights,
        "oof_auc": float(roc_auc_score(y, logits)),
        "platt_slope": slope,
        "platt_intercept": bias,
    }


def expand_prior(model, prop_ids):
    """Express the old solve logit in signed indicators of the current library.

    Each represented sign contributes one to its count. This absorbs the old
    standardisation without counting any newly added predicates by mistake.
    """
    head = model["strict_solve"]
    intercept = head["intercept"]
    weights = Counter(head["weights"])
    counted = model.get("count_properties", prop_ids)
    if (not counted or len(set(counted)) != len(counted)
            or not set(counted) <= set(prop_ids)):
        raise ValueError("invalid prior count vocabulary")
    seen = set()
    for key, mean, std in zip(model["numeric_features"], model["numeric_means"],
                              model["numeric_stds"], strict=True):
        if key not in NUMERIC or key in seen or not math.isfinite(std) or std <= 0:
            raise ValueError("invalid prior standardisation")
        seen.add(key)
        step = weights.pop(key, 0) / std
        intercept -= mean * step
        signs = {"n:ar": "+-", "n:cs": "+-", "n:cp": "+", "n:cn": "-"}[key]
        kind, names = ("r", prop_ids) if key == "n:ar" else ("c", counted)
        for name in names:
            for sign in signs:
                weights[f"{kind}:{sign}{name}"] += step
    permitted = {f"{k}:{s}{p}" for k in "rc" for s in "+-" for p in prop_ids}
    if (not weights.keys() <= permitted or not math.isfinite(intercept)
            or any(not math.isfinite(v) for v in weights.values())):
        raise ValueError("unknown or invalid prior weight")
    return intercept, weights


def sign_factor(support, width):
    """Factor a correlation matrix for the regularisation of signed effects."""
    import numpy as np

    # Each pair count gives a dot product of two indicator columns. Their
    # diagonal entries give the sums, so no list of space names is needed.
    joint = np.empty((width, width, 2))
    for i, row in zip(range(width), support["pairs"], strict=True):
        if len(row) != i + 1:
            raise ValueError("expected lower triangular profile counts")
        joint[i, :i+1] = joint[:i+1, i] = row
    # Keep some independent variation even for signs always seen together.
    covariance = 0.3 * np.eye(width)
    for j, (total, weight) in enumerate(zip(support["totals"], (0.6, 0.4), strict=True)):
        if not total:
            continue
        counts = joint[:, :, j]
        gram = counts - np.outer(counts.diagonal(), counts.diagonal()) / total
        norm = np.sqrt(np.maximum(gram.diagonal(), 0))
        divisor = np.outer(norm, norm)
        correlation = np.divide(gram, divisor, where=divisor > 0, out=np.zeros_like(gram))
        covariance += 0.7 * weight * correlation
    return np.linalg.cholesky(covariance)


def adapt_head(prop_ids, names, x, y, prior, scales, support=None):
    """Fit a regularised logistic correction with the prior logit as offset."""
    import numpy as np
    from scipy.optimize import minimize
    from scipy.special import expit

    if any(not math.isfinite(v) or v < 0 for v in scales):
        raise ValueError("expected finite, nonnegative scales")
    if len(set(y)) != 2:
        raise ValueError("need both proposed answers and unsolved questions")
    slope, shape, raw, closed = scales
    y = np.asarray(y, dtype=float)
    n = 2 * len(prop_ids)
    bias, weights = expand_prior(prior, prop_ids)
    initial = np.array([weights[name] for name in names[:2*n]])
    offset = bias + x[:, :2*n] @ initial
    # Closure signs of each polarity, arity and negative raw signs. Use
    # training moments only. The offset coefficient starts at one.
    counts = np.column_stack((offset, x[:, -1], x[:, -2], x[:, -4], x[:, 1:n:2].sum(axis=1)))
    if support is not None:
        counts = np.column_stack((counts, support["rows"]))
    means, stds = counts.mean(axis=0), counts.std(axis=0)
    stds[stds < 1e-12] = 1
    scale = shape / stds
    scale[0] = slope
    factor = sign_factor(support, n) if support is not None and "pairs" in support else None
    signs = x[:, :n] if factor is None else x[:, :n] @ factor
    design = np.column_stack(((counts - means) * scale, raw * signs, closed * x[:, n:2*n]))

    def objective(params):
        z = offset + params[0] + design @ params[1:]
        residual = expit(z) - y
        loss = np.logaddexp(0, z).sum() - z @ y + 0.5 * (params[1:] @ params[1:])
        return loss, np.r_[residual.sum(), design.T @ residual + params[1:]]

    fit = minimize(objective, np.zeros(design.shape[1] + 1), method="L-BFGS-B", jac=True,
                   options={"maxiter": 500, "ftol": 1e-13, "gtol": 1e-7})
    if not fit.success:
        raise ValueError(f"logistic correction failed: {fit.message}")
    start = 1 + len(scale)
    adjustment = fit.x[1:start] * scale
    extra, negative, positive, arity, neg_raw = adjustment[:5]
    # Fold the sign counts into the literal weights. The profile counts
    # remain separate since they depend on the conjunction as a whole.
    out = (1 + extra) * initial
    coefficients = fit.x[start:start+n]
    if factor is not None:
        coefficients = factor @ coefficients
    out[:n] += coefficients * raw + arity
    out[1:n:2] += neg_raw
    out[n:] += fit.x[start+n:] * closed
    out[n::2] += positive
    out[n+1::2] += negative
    intercept = bias * (1 + extra) + fit.x[0] - adjustment @ means
    if not np.allclose(intercept + x[:, :2*n] @ out + counts[:, 5:] @ adjustment[5:],
                       offset + fit.x[0] + design @ fit.x[1:], atol=1e-10, rtol=0):
        raise ValueError("folded predictor changed the fitted logits")
    weights = {name: float(w) for name, w in zip(names[:2*n], out, strict=True) if w}
    if support is not None:
        weights.update(zip(support["names"], map(float, adjustment[5:]), strict=True))
    return {"intercept": float(intercept), "weights": weights}


def forward_folds(queries, closures, initial, block):
    """Train on the prefix before each complete pilot, guarding against implications."""
    n = len(queries)
    if not 0 < initial < n or block < 1 or (n - initial) % block or len(closures) != n:
        raise ValueError("expected an initial sample followed by one or more complete pilots")
    raw = list(map(set, queries))
    closed = list(map(set, closures))
    for start in range(initial, n, block):
        end = start + block
        if any(raw[i] <= closed[j] or raw[j] <= closed[i]
               for i in range(start, end) for j in range(start)):
            raise ValueError("a calibration pilot is comparable to an earlier training question")
        yield start, end


def forward_calibration(folds, prop_ids, names, x, y, prior, scales, support):
    """Fit a single logistic correction to predictions made on successive unseen pilots."""
    import numpy as np

    scores = []
    labels = []
    for start, end in folds:
        subset = dict(support, rows=support["rows"][:start]) if support is not None else None
        head = adapt_head(prop_ids, names, x[:start], y[:start], prior, scales, subset)
        # adapt_head folds the four numeric features into the signs.
        w = head["weights"]
        pred = head["intercept"] + x[start:end] @ [w.get(name, 0) for name in names]
        if support is not None:
            counts = np.asarray(support["rows"][start:end])
            pred += counts @ [w.get(name, 0) for name in support["names"]]
        scores.extend(pred)
        labels.extend(y[start:end])
    if len(set(labels)) != 2:
        raise ValueError("calibration needs both proposed answers and unsolved questions")
    return platt(np.asarray(scores), np.asarray(labels))


def calibrated_head(head, slope, intercept):
    """Map strict-solve logits to strict-solve logits, preserving the ranking."""
    if not math.isfinite(slope) or slope <= 0 or not math.isfinite(intercept):
        raise ValueError("expected a finite calibration with positive slope")
    return {
        "intercept": slope * head["intercept"] + intercept,
        "weights": {k: slope * v for k, v in head["weights"].items()},
    }


def fit_model(args, items, labels):
    kb = read(args.kb)
    prop_ids = [p["id"] for p in kb["properties"]]
    queries = [row["lits"] for row in items]
    if len(set(map(frozenset, queries))) != len(queries):
        raise ValueError("duplicate training questions")
    with tempfile.TemporaryDirectory() as tmp:
        q, c = Path(tmp) / "queries.json", Path(tmp) / "closures.json"
        q.write_text(json.dumps(queries))
        cmd = [args.binary, "dump-closures", "--pool", args.pool,
               "--queries", q, "--out", c, "--fingerprint", kb["fingerprint"]]
        path = Path(tmp) / "support.json"
        if args.support:
            cmd.extend(["--support-out", path])
        if args.correlate:
            cmd.append("--pair-counts")
        if args.both_signs:
            cmd.append("--both-signs")
        subprocess.run(cmd, check=True)
        support = read(path) if args.support else None
        if args.both_signs and "w:known-min" not in support["names"]:
            raise ValueError("rebuild tbe-frontier to count both signs")
        closures = read(c)
        names, x = features(prop_ids, queries, closures)
    if args.prior:
        prior = read(args.prior)
        if prior.get("kb_fingerprint") != kb["fingerprint"]:
            raise ValueError("project the prior to the current knowledge base first")
        scales = args.scales if args.scales is not None else [0.5, 0.2, 0.45, 0.17]
        y = labels["strict_solve"]
        calibration = {}
        if args.forward_calibration:
            initial, block = args.forward_calibration
            folds = forward_folds(queries, closures, initial, block)
            a, b = forward_calibration(folds, prop_ids, names, x, y, prior, scales, support)
            calibration = {"forward_calibration": dict(initial=initial, block=block, slope=a, intercept=b)}
        head = adapt_head(prop_ids, names, x, y, prior, scales, support)
        if args.forward_calibration:
            head = calibrated_head(head, a, b)
        return {
            "kb_fingerprint": kb["fingerprint"],
            **calibration,
            **({"pool_digest": support["pool_digest"]} if support is not None else {}),
            **({"correlate": True} if args.correlate else {}),
            **({"both_signs": True} if args.both_signs else {}),
            "sample_size": len(items),
            "scales": scales,
            "count_properties": prop_ids,
            "numeric_features": [], "numeric_means": [], "numeric_stds": [],
            "strict_solve": head,
        }
    means, stds = standardize(x)
    return {
        "kb_fingerprint": kb["fingerprint"],
        "sample_size": len(items),
        "seed": args.seed,
        "numeric_features": NUMERIC,
        "numeric_means": means.tolist(),
        "numeric_stds": stds.tolist(),
        **{name: fit_head(names, x, y, args.seed) for name, y in labels.items()},
    }


def wilson(successes, n):
    """A descriptive pooled binomial interval. It ignores reader effects."""
    z = 1.959963984540054
    p = successes / n
    center = (p + z * z / (2 * n)) / (1 + z * z / n)
    half = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n**2)) / (1 + z * z / n)
    return [max(0.0, center - half), min(1.0, center + half)]


def assess(items, labels):
    """Audit equal allocations to equal-sized score strata on the frozen portfolio."""
    import numpy as np
    from scipy.special import expit, logit
    from sklearn.metrics import brier_score_loss, log_loss, roc_auc_score

    if "verified_solve" not in labels:
        raise ValueError("audit requires an explicit verified boolean for every rating")
    y = np.asarray(labels["strict_solve"])
    verified = np.asarray(labels["verified_solve"])
    pred = np.array([1 - row["p_strict_unsolved"] for row in items])
    if not np.all((0 < pred) & (pred < 1)):
        raise ValueError("expected finite probabilities strictly between 0 and 1")
    strata = np.array([row["stratum"] for row in items])
    expected = {(s, r): PER_READER_PER_QUINTILE
                for s in range(QUINTILES) for r in range(1, READERS + 1)}
    if (Counter((r["stratum"], r["reader"]) for r in items) != expected
            or len({frozenset(r["lits"]) for r in items}) != len(items)):
        raise ValueError("expected a complete, balanced validation draw")

    def summary(mask):
        return {
            "n": int(mask.sum()),
            "mean_predicted_unsolved": float(1 - pred[mask].mean()),
            "unsolved": int((~y[mask]).sum()),
            "verified": int(verified[mask].sum()),
            **(audit_counts(labels, np.flatnonzero(mask)) if "answer" in labels else {}),
        }

    # The full fit describes this sample. Also test transfer to a reader whose
    # judgments were all withheld, retaining equal allocations in every quintile.
    readers = np.array([row["reader"] for row in items])
    held_brier = held_loss = None
    if len(set(y)) == 2:
        logits = logit(pred)
        slope, intercept = platt(logits, y)
        recalibrated = expit(slope * logits + intercept)
        fitted_brier = float(brier_score_loss(y, recalibrated))
        fitted_loss = float(log_loss(y, recalibrated))
        auc = float(roc_auc_score(y, pred))
        held_predictions = np.empty_like(pred)
        for reader in range(1, READERS + 1):
            test = readers == reader
            if len(set(y[~test])) < 2:
                break
            a, b = platt(logits[~test], y[~test])
            held_predictions[test] = expit(a * logits[test] + b)
        else:
            held_brier = float(brier_score_loss(y, held_predictions))
            held_loss = float(log_loss(y, held_predictions))
    else:
        slope = intercept = auc = fitted_brier = fitted_loss = None
    total = summary(np.ones(len(y), dtype=bool))
    if "immediate" in total:
        total["immediate_wilson95"] = wilson(total["immediate"], len(y))
    return {
        **total,
        "unsolved_wilson95": wilson(total["unsolved"], len(y)),
        "without_verified_resolution_wilson95": wilson(len(y) - total["verified"], len(y)),
        "strata": [summary(strata == v) for v in range(QUINTILES)],
        "readers": [summary(readers == i) for i in range(1, READERS + 1)],
        "brier": float(brier_score_loss(y, pred)),
        "log_loss": float(log_loss(y, pred, labels=[False, True])),
        "auc": auc,
        "platt_slope": slope,
        "platt_intercept": intercept,
        "platt_in_sample_brier": fitted_brier,
        "platt_in_sample_log_loss": fitted_loss,
        "platt_held_out_reader_brier": held_brier,
        "platt_held_out_reader_log_loss": held_loss,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--items", type=Path, required=True)
    parser.add_argument("--ratings", type=Path)
    parser.add_argument("--out", type=Path, required=True)
    modes = parser.add_subparsers(dest="mode", required=True)
    fit = modes.add_parser("fit")
    fit.add_argument("--kb", type=Path, required=True)
    fit.add_argument("--pool", type=Path, required=True)
    fit.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    fit.add_argument("--seed", type=int, default=1773)
    fit.add_argument("--prior", type=Path, help="update a projected model using new first attempts")
    fit.add_argument("--support", action="store_true",
                     help="include example counts for individual signs and one-condition deletions")
    fit.add_argument("--correlate", action="store_true",
                     help="correlate fitted sign effects using co-occurrence in example profiles")
    fit.add_argument("--both-signs", action="store_true",
                     help="distinguish rare signs from sparsely studied properties")
    fit.add_argument("--scales", type=float, nargs=4, metavar=("SLOPE", "COUNT", "RAW", "CLOSURE"),
                     help="regularisation scales for the correction to --prior")
    fit.add_argument("--forward-calibration", type=int, nargs=2, metavar=("INITIAL", "BLOCK"),
                     help="recalibrate on successive pilots of BLOCK items after INITIAL training items")
    sample = modes.add_parser("draw")
    sample.add_argument("--kb", type=Path, required=True)
    sample.add_argument("--metadata", type=Path, help="property metadata for a portfolio JSON file")
    sample.add_argument("--pool", type=Path, help="compiled pool for an unpacked release")
    sample.add_argument("--model-json", type=Path, help="fitted model for an unpacked release")
    sample.add_argument("--holdout", type=Path,
                        help="omit reusable development questions and check exclusions on archive replay")
    sample.add_argument("--binary", type=Path, default=Path("rust/target/release/tbe-frontier"))
    sample.add_argument("--seed", type=int, default=17732601)
    audit = modes.add_parser("audit")
    audit.add_argument("--verification", type=Path, help="separate JSON output of verify-answers")
    args = parser.parse_args()
    if args.mode == "fit" and args.scales is not None and args.prior is None:
        parser.error("--scales requires --prior")
    if args.mode == "fit" and args.forward_calibration and args.prior is None:
        parser.error("--forward-calibration requires --prior")
    if args.mode == "fit" and args.support and args.prior is None:
        parser.error("--support requires --prior")
    if args.mode == "fit" and args.correlate and not args.support:
        parser.error("--correlate requires --support")
    if args.mode == "fit" and args.both_signs and not args.support:
        parser.error("--both-signs requires --support")
    if args.mode == "draw":
        if args.items.is_dir():
            if not args.pool or not args.model_json or args.metadata:
                parser.error("use --pool and --model-json with the unpacked release")
            draw_release(args)
        else:
            if not args.metadata or args.pool or args.model_json:
                parser.error("use --metadata with the frozen portfolio")
            draw(args, read(args.items))
        return
    items = read(args.items)
    if not args.ratings:
        parser.error("--ratings is required for fit and audit")
    checks = read(args.verification) if args.mode == "audit" and args.verification else None
    labels = outcomes(items, read(args.ratings), checks)
    result = fit_model(args, items, labels) if args.mode == "fit" else assess(items, labels)
    args.out.write_text(json.dumps(result, indent=2, allow_nan=False) + "\n")


if __name__ == "__main__":
    main()
