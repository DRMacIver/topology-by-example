/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.RectBorel
public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete

/-!
# Reading `extraZero c n`-names for Borel codes as ground Borel sets

We formalize the exact `n`-parameterized Borel reading of
`notes/forcing/eight-models/extensions.md` (lines 135–208) for the base
orders `extraZero c n = J^n`, proving the two-way forcing soundness
equivalence (`Reads.sound_fwd` and `Reads.sound_bwd`) needed to construct
`FullThetaTower.zero' c : FullThetaTower M c.X`:

1. `incompat_rectSet_empty`: incompatible rectangles `p, q ∈ J^n` are
   disjoint on all sufficiently late tuples in `c.X^n` (by `Resolved.omit`
   and `rectSet_borel`).
2. `fiberSlice`: the `x`-fiber `{ x ∈ c.X^n | (x, y) ∈ B }` of a joint
   Borel set `B ∈ borel M.carrier c.X (zfNat (n + k))` at a fixed
   `y ∈ tuples M.carrier c.X (zfNat k)`.
3. `cylProd`: the ground product `rectSet c n p × cyl(i, j, b)` in
   `tuples M.carrier c.X (zfNat (n + k))`, with `cylProd_borel`.
4. `Reads c n k τ p s B`: the 5-constructor inductive Borel reading of a
   `J^n`-name `τ` for a deterministic code node `s` below `p ∈ J^n`.
5. `Reads.borel`: every reading `B` belongs to `borel M.carrier c.X (zfNat (n + k))`.
6. `Reads.sound`: for every `y ∈ tuples M.carrier c.X (zfNat k)` and `r ≤ p`,
   - `r` forces `y` in the evaluated set iff densely many `r' ≤ r` ensure `fiberSlice B y`;
   - `r` ensuring `fiberSlice B y` forces `y` in the evaluated set.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {c : Construction M.carrier}
  {n k : ℕ} {p q r τ s B y : ZFSet.{u}}

/-- Helper: concatenate an `n`-tuple `x` and a `k`-tuple `y` into an `(n + k)`-tuple. -/
def concatTuple (n k : ℕ) (x y : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (n + k) fun i ↦
    if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))

/-- `concatTuple` maps `tuples V X n × tuples V X k` into `tuples V X (n + k)`. -/
theorem concatTuple_mem_tuples {V : Set ZFSet.{u}} [TransitiveModel V] {X x y : ZFSet.{u}}
    (hx : X ∈ V) (hxm : x ∈ tuples V X (zfNat n)) (hym : y ∈ tuples V X (zfNat k)) :
    concatTuple n k x y ∈ tuples V X (zfNat (n + k)) := by
  have hxf := (mem_tuples hx (zfNat_mem_omega n)).mp hxm
  have hyf := (mem_tuples hx (zfNat_mem_omega k)).mp hym
  refine (mem_tuples hx (zfNat_mem_omega (n + k))).mpr (tuple_func fun i ↦ ?_)
  split_ifs with hi
  · exact apply_mem_codomain hxf (index_mem ⟨i.val, hi⟩)
  · exact apply_mem_codomain hyf (index_mem ⟨i.val - n, by omega⟩)

/-- `dropLast n` of `concatTuple n k x y` recovers `x`. -/
theorem dropLast_concatTuple {V : Set ZFSet.{u}} [TransitiveModel V] {X x y : ZFSet.{u}}
    (hx : X ∈ V) (hxm : x ∈ tuples V X (zfNat n)) (hym : y ∈ tuples V X (zfNat k)) :
    dropLast n (concatTuple n k x y) = x := by
  have hcf := (mem_tuples hx (zfNat_mem_omega (n + k))).mp (concatTuple_mem_tuples hx hxm hym)
  have hxf := (mem_tuples hx (zfNat_mem_omega n)).mp hxm
  refine func_ext (dropLast_func hcf) hxf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropLast hcf hi]
  change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
    if s.val < n then apply x (zfNat s.val) else apply y (zfNat (s.val - n))) (zfNat j.val) = _
  rw [tuple_apply (i := ⟨j.val, by omega⟩)]
  simp [j.isLt]

/-- `dropFirst` preserves `IsFunc` into any codomain `A`. -/
private theorem dropFirst_func_any {A p : ZFSet.{u}}
    (hp : ZFSet.IsFunc (zfNat (n + k)) A p) :
    ZFSet.IsFunc (zfNat k) A (dropFirst n k p) :=
  tuple_func fun i ↦ apply_mem_codomain hp (index_mem (Fin.natAdd n i))

/-- `dropFirst n k` of `concatTuple n k x y` recovers `y`. -/
theorem dropFirst_concatTuple {V : Set ZFSet.{u}} [TransitiveModel V] {X x y : ZFSet.{u}}
    (hx : X ∈ V) (hxm : x ∈ tuples V X (zfNat n)) (hym : y ∈ tuples V X (zfNat k)) :
    dropFirst n k (concatTuple n k x y) = y := by
  have hcf := (mem_tuples hx (zfNat_mem_omega (n + k))).mp (concatTuple_mem_tuples hx hxm hym)
  have hyf := (mem_tuples hx (zfNat_mem_omega k)).mp hym
  refine func_ext (dropFirst_func_any hcf) hyf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropFirst (i := j)]
  change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
    if s.val < n then apply x (zfNat s.val) else apply y (zfNat (s.val - n)))
    (zfNat (n + j.val)) = _
  rw [tuple_apply (i := ⟨n + j.val, by omega⟩)]
  simp

/-- `concatTuple` inverts `(dropLast n, dropFirst n k)`. -/
theorem concatTuple_drop {V : Set ZFSet.{u}} [TransitiveModel V] {X t : ZFSet.{u}}
    (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat (n + k))) :
    concatTuple n k (dropLast n t) (dropFirst n k t) = t := by
  have htf := (mem_tuples hx (zfNat_mem_omega (n + k))).mp ht
  have hdl := (mem_tuples hx (zfNat_mem_omega n)).mpr (dropLast_func htf)
  have hdf := (mem_tuples hx (zfNat_mem_omega k)).mpr (dropFirst_func_any htf)
  refine func_ext ((mem_tuples hx (zfNat_mem_omega (n + k))).mp
    (concatTuple_mem_tuples hx hdl hdf)) htf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
    if s.val < n then apply (dropLast n t) (zfNat s.val)
    else apply (dropFirst n k t) (zfNat (s.val - n))) (zfNat j.val) = apply t (zfNat j.val)
  rw [tuple_apply (i := j)]
  split_ifs with hj
  · exact apply_dropLast htf (index_mem ⟨j.val, hj⟩)
  · rw [apply_dropFirst (i := ⟨j.val - n, by omega⟩)]
    exact congrArg (fun m ↦ apply t (zfNat m)) (by dsimp only; omega)

/-- Helper: `dropLast n` of a tuple in `tuples V X (zfNat (n + k))` lies in `tuples V X n`. -/
theorem dropLast_mem_tuples {V : Set ZFSet.{u}} [TransitiveModel V] {X t : ZFSet.{u}}
    (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat (n + k))) :
    dropLast n t ∈ tuples V X (zfNat n) :=
  (mem_tuples hx (zfNat_mem_omega n)).mpr
    (dropLast_func ((mem_tuples hx (zfNat_mem_omega (n + k))).mp ht))

/-- Helper: `dropFirst n k` of a tuple in `tuples V X (zfNat (n + k))` lies in `tuples V X k`. -/
theorem dropFirst_mem_tuples {V : Set ZFSet.{u}} [TransitiveModel V] {X t : ZFSet.{u}}
    (hx : X ∈ V) (ht : t ∈ tuples V X (zfNat (n + k))) :
    dropFirst n k t ∈ tuples V X (zfNat k) :=
  (mem_tuples hx (zfNat_mem_omega k)).mpr
    (dropFirst_func_any ((mem_tuples hx (zfNat_mem_omega (n + k))).mp ht))

/-- Helper: `dropLast` on a product rectangle condition. -/
theorem on_dropLast {t : ZFSet.{u}} (hp : ZFSet.IsFunc (zfNat (n + k)) c.J p)
    (ht : ZFSet.IsFunc (zfNat (n + k)) c.X t)
    (hon : On (zfNat (n + k)) t p) :
    On (zfNat n) (dropLast n t) (dropLast n p) := by
  intro i hi
  have hsub : i ∈ zfNat (n + k) := by
    obtain ⟨j, rfl⟩ := index_cases hi; exact index_mem (Fin.castAdd k j)
  rw [apply_dropLast ht hi, apply_dropLast hp hi]
  exact hon i hsub

/-- Helper: `dropFirst` on a product rectangle condition. -/
theorem on_dropFirst {t : ZFSet.{u}} (hon : On (zfNat (n + k)) t p) :
    On (zfNat k) (dropFirst n k t) (dropFirst n k p) := by
  intro i hi
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropFirst (i := j), apply_dropFirst (i := j)]
  exact hon (zfNat (n + j.val)) (index_mem (Fin.natAdd n j))

/-- Helper: if `r, w ∈ (extraZero c n).P` and `Ensures c (zfNat n) r (rectSet c n w)`,
then `r ≤ w` in `extraZero c n`. -/
theorem le_of_ensures_rectSet (c : Construction M.carrier)
    (hr : r ∈ (extraZero c n).P) (hw : p ∈ (extraZero c n).P)
    (hew : Ensures c (zfNat n) r (rectSet c n p)) :
    (extraZero c n).Le r p := by
  classical
  have hrf := c.forest.mem_power.mp hr
  have hpf := c.forest.mem_power.mp hw
  refine c.forest.le_iff.mpr ⟨hrf, hpf, fun i hi s hsR ↦ ?_⟩
  by_contra hsP
  have hTi := apply_mem_codomain hrf hi
  have hsubT := c.forest.cone _ hTi s hsR
  let r' := zfFinSeq n fun j ↦
    if zfNat j.val = i then sacksSubtree (apply r i) s else apply r (zfNat j.val)
  have hr'f : ZFSet.IsFunc (zfNat n) c.J r' := tuple_func fun j ↦ by
    split_ifs with hj
    · exact hsubT
    · exact apply_mem_codomain hrf (index_mem j)
  have hr'r : Below (zfNat n) r' r := fun j hj ↦ by
    obtain ⟨j₀, rfl⟩ := index_cases hj
    change apply (zfFinSeq n fun a ↦
      if zfNat a.val = i then sacksSubtree (apply r i) s else apply r (zfNat a.val))
      (zfNat j₀.val) ⊆ apply r (zfNat j₀.val)
    rw [tuple_apply]
    split_ifs with he
    · rw [he]; exact fun _ h ↦ (ZFSet.mem_sep.mp h).1
    · exact fun _ h ↦ h
  obtain ⟨α, hα, hins⟩ := hew
  obtain ⟨t, hlate, hon⟩ := late_rectangle c (zfNat_mem_omega n) hr'f hα
  have hon_p := (mem_rectSet.mp (hins t hlate (hon.mono hr'r))).2
  obtain ⟨j₀, rfl⟩ := index_cases hi
  have hbody := hon (zfNat j₀.val) hi
  change InTreeBody (apply t (zfNat j₀.val)) (apply r' (zfNat j₀.val)) at hbody
  have hr'_eq : apply r' (zfNat j₀.val) = sacksSubtree (apply r (zfNat j₀.val)) s := by
    change apply (zfFinSeq n fun a ↦
      if zfNat a.val = zfNat j₀.val then sacksSubtree (apply r (zfNat j₀.val)) s
      else apply r (zfNat a.val)) (zfNat j₀.val) = _
    rw [tuple_apply (f := fun a : Fin n ↦
      if zfNat a.val = zfNat j₀.val then sacksSubtree (apply r (zfNat j₀.val)) s
      else apply r (zfNat a.val)) j₀]
    simp
  rw [hr'_eq] at hbody
  have htf := (mem_tuples c.mem_X (zfNat_mem_omega n)).mp hlate.1
  have hxi := apply_mem_codomain htf hi
  have hs_sub : s ⊆ apply t (zfNat j₀.val) :=
    extends_node (mem_sacksP.mp (c.forest.sub hTi)) hsR (c.points hxi) hbody
  have hs_rnd : s ∈ rndBinSeqs.{u} := (mem_sacksP.mp (c.forest.sub hTi)).2.1 hsR
  exact hsP (hon_p (zfNat j₀.val) hi s hs_rnd hs_sub)

/-- Incompatible conditions in `extraZero c n` have disjoint rectangles above
some countable threshold `α ∈ aleph1In M.carrier`. -/
theorem incompat_rectSet_empty (c : Construction M.carrier)
    (hp : p ∈ (extraZero c n).P) (hq : q ∈ (extraZero c n).P)
    (hinc : ¬ (extraZero c n).Compat p q) :
    ∃ α ∈ aleph1In M.carrier, ∀ t, Late c (zfNat n) α t →
      ¬ (On (zfNat n) t p ∧ On (zfNat n) t q) := by
  have hX := c.mem_X
  have hn := zfNat_mem_omega.{u} n
  have hnv := TransitiveModel.trans (M := M.carrier) omega_mem hn
  have hB : rectSet c n p ∩ rectSet c n q ∈ borel M.carrier c.X (zfNat n) :=
    borel_inter hX hnv (rectSet_borel c hp) (rectSet_borel c hq)
  have hnot_pos : ¬ Positive M.carrier c.X (zfNat n) (rectSet c n p ∩ rectSet c n q) := by
    intro hpos
    obtain ⟨r, hr, hens⟩ := ensures_of_positive c hn hB hpos
    have hrm : r ∈ (extraZero c n).P := c.forest.mem_power.mpr (ZFSet.mem_funs.mp hr)
    exact hinc ⟨r, hrm,
      le_of_ensures_rectSet c hrm hp (hens.mono fun _ h ↦ (ZFSet.mem_inter.mp h).1),
      le_of_ensures_rectSet c hrm hq (hens.mono fun _ h ↦ (ZFSet.mem_inter.mp h).2)⟩
  have hav := TransitiveModel.trans (borel_mem _ hX _ hnv) hB
  obtain ⟨α, hα, h'⟩ := (resolved c hn hB).omit hn
    (c.forest.mem_power.mp (c.forest.power n).one_mem_P) hav
    fun r hr _ hens ↦ hnot_pos (hens.positive hn hr)
  refine ⟨α, hα, fun t hlate ⟨hp', hq'⟩ ↦ ?_⟩
  exact (mem_neg.mp (h' t hlate (on_full c n t))).2
    (ZFSet.mem_inter.mpr ⟨mem_rectSet.mpr ⟨hlate.1, hp'⟩, mem_rectSet.mpr ⟨hlate.1, hq'⟩⟩)

/-- Helper: the `x`-fiber `{ x ∈ c.X^n | concatTuple n k x y ∈ B }` of a joint set `B`. -/
def fiberSlice (c : Construction M.carrier) (n k : ℕ) (B y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ concatTuple n k x y ∈ B) (tuples M.carrier c.X (zfNat n))

/-- Membership in `fiberSlice`. -/
theorem mem_fiberSlice {x : ZFSet.{u}} :
    x ∈ fiberSlice c n k B y ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧ concatTuple n k x y ∈ B :=
  ZFSet.mem_sep

/-- Finite conjunction asserting that `t` agrees with `concatTuple n k x y` on
all indices `< m`. -/
private def agreesPrefix (n : ℕ) (y : ZFSet.{u}) : ℕ → ZFSet.{u} → ZFSet.{u} → Prop
  | 0, _, _ => True
  | m + 1, t, x =>
    agreesPrefix n y m t x ∧
      if m < n then ZFSet.pair (zfNat m) (apply x (zfNat m)) ∈ t
      else ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t

/-- `agreesPrefix` is definable for any `y ∈ M.carrier`. -/
private theorem def_agreesPrefix (n : ℕ) (hy : y ∈ M.carrier) (m : ℕ) :
    Definable2 M.carrier (agreesPrefix n y m) := by
  induction m with
  | zero =>
    exact (Delta0Pred.eq TransitiveModel.nonempty 0 0).toDefinable.of_iff fun _ _ ↦ by
      simp [agreesPrefix]
  | succ m ih =>
    have hstep : Definable2 M.carrier fun t x ↦
        if m < n then ZFSet.pair (zfNat m) (apply x (zfNat m)) ∈ t
        else ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t := by
      have hmm : zfNat.{u} m ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega m)
      split_ifs with hlt
      · have h1 : Definable2 M.carrier fun t x ↦
            ∃ v ∈ M.carrier, v = apply x (zfNat m) ∧ ZFSet.pair (zfNat m) v ∈ t := by
          zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
        exact h1.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, rfl, hm⟩ ↦ hm,
           fun hm ↦ ⟨apply (ρ 1) (zfNat m), app_mem (ρ 1) (hρ 1) _ hmm, rfl, hm⟩⟩
      · have hvm : apply y (zfNat (m - n)) ∈ M.carrier :=
          app_mem y hy _ (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega _))
        have h1 : Definable2 M.carrier fun t _ ↦
            ZFSet.pair (zfNat m) (apply y (zfNat (m - n))) ∈ t := by
          zfdef
        exact h1.of_iff fun _ _ ↦ Iff.rfl
    exact ih.and hstep

/-- `concatTuple n k x y` agrees with `agreesPrefix` on all `m ≤ n + k`. -/
private theorem agreesPrefix_concatTuple (n k : ℕ) (x y : ZFSet.{u}) {m : ℕ}
    (hm : m ≤ n + k) : agreesPrefix n y m (concatTuple n k x y) x := by
  induction m with
  | zero => trivial
  | succ m ih =>
    refine ⟨ih (Nat.le_of_succ_le hm), ?_⟩
    let hidx : Fin (n + k) := ⟨m, hm⟩
    let f : Fin (n + k) → ZFSet.{u} := fun i ↦
      if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))
    have happ : apply (concatTuple n k x y) (zfNat m) = f hidx :=
      tuple_apply (f := f) hidx
    have hpair : ZFSet.pair (zfNat m) (apply (concatTuple n k x y) (zfNat m)) ∈
        concatTuple n k x y :=
      graph (tuple_func (f := f)
        (A := ZFSet.sUnion (ZFSet.range fun i : Fin (n + k) ↦ ({f i} : ZFSet.{u})))
        fun i ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩,
          ZFSet.mem_singleton.mpr rfl⟩) (index_mem hidx)
    rw [happ] at hpair
    dsimp only [f, hidx] at hpair
    split_ifs with hlt <;> simpa [hlt] using hpair

/-- Characterization of `t = concatTuple n k x y` via `IsFunction`, `dom`, and `agreesPrefix`. -/
private theorem eq_concatTuple_iff (n k : ℕ) {t x y : ZFSet.{u}} :
    t = concatTuple n k x y ↔
      IsFunction t ∧ dom t = zfNat (n + k) ∧ agreesPrefix n y (n + k) t x := by
  let f : Fin (n + k) → ZFSet.{u} := fun i ↦
    if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))
  have hcf : ZFSet.IsFunc (zfNat (n + k))
      (ZFSet.sUnion (ZFSet.range fun i ↦ ({f i} : ZFSet.{u}))) (concatTuple n k x y) :=
    tuple_func fun i ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩,
      ZFSet.mem_singleton.mpr rfl⟩
  constructor
  · rintro rfl
    exact ⟨isFunction_of_isFunc hcf, dom_eq_of_isFunc hcf,
      agreesPrefix_concatTuple n k x y le_rfl⟩
  · rintro ⟨htf, hdom, hag⟩
    have hmem_ag : ∀ (m : ℕ), m ≤ n + k → agreesPrefix n y m t x →
        ∀ j : Fin (n + k), j.val < m → ZFSet.pair (zfNat j.val) (f j) ∈ t := by
      intro m hm ha
      induction m with
      | zero => intro j hj; omega
      | succ m ih =>
        intro j hj
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | he
        · exact ih (Nat.le_of_succ_le hm) ha.1 j hlt
        · have hj' : j = ⟨m, hm⟩ := Fin.ext he
          rw [hj']; dsimp only [f]; split_ifs with hlt <;> simpa [hlt] using ha.2
    have hsub1 : concatTuple n k x y ⊆ t := by
      intro z hz
      obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
      obtain ⟨j, rfl⟩ := index_cases hi
      have hveq : v = f j := (apply_eq_of_mem (isFunction_of_isFunc hcf) hz).symm.trans
        (tuple_apply (f := f) j)
      rw [hveq]; exact hmem_ag (n + k) le_rfl hag j j.isLt
    have hsub2 : t ⊆ concatTuple n k x y := by
      intro z hz
      obtain ⟨i, v, rfl⟩ := htf.1 z hz
      have hi : i ∈ zfNat (n + k) := hdom ▸ mem_dom.mpr ⟨v, hz⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      have hmem := hmem_ag (n + k) le_rfl hag j j.isLt
      have hv : v = f j := htf.2 (zfNat j.val) v (f j) hz hmem
      rw [hv, ← tuple_apply (f := f) j]
      exact graph hcf hi
    exact ZFSet.ext fun z ↦ ⟨fun h ↦ hsub2 h, fun h ↦ hsub1 h⟩

/-- `concatTuple n k x y` belongs to `M.carrier` whenever `x, y ∈ M.carrier`. -/
theorem concatTuple_mem (n k : ℕ) {x y : ZFSet.{u}}
    (hx : x ∈ M.carrier) (hy : y ∈ M.carrier) :
    concatTuple n k x y ∈ M.carrier := by
  let f : Fin (n + k) → ZFSet.{u} := fun i ↦
    if i.val < n then apply x (zfNat i.val) else apply y (zfNat (i.val - n))
  have hf_m : ∀ i, f i ∈ M.carrier := fun i ↦ by
    dsimp only [f]
    split_ifs
    · exact app_mem x hx _ (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega _))
    · exact app_mem y hy _ (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega _))
  have hbuild : ∀ (m : ℕ), m ≤ n + k →
      ZFSet.sep (fun z ↦ ∃ j : Fin (n + k), j.val < m ∧ z = ZFSet.pair (zfNat j.val) (f j))
        (concatTuple n k x y) ∈ M.carrier := by
    intro m hm
    induction m with
    | zero =>
      have heq : ZFSet.sep (fun z ↦ ∃ j : Fin (n + k), j.val < 0 ∧
          z = ZFSet.pair (zfNat j.val) (f j)) (concatTuple n k x y) = ∅ := by
        ext z; simp
      rw [heq]; exact empty_mem M.carrier
    | succ m ih =>
      have hprev := ih (Nat.le_of_succ_le hm)
      have hpair := pair_mem (TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega m))
        (hf_m ⟨m, hm⟩)
      have hmem_m : ZFSet.pair (zfNat m) (f ⟨m, hm⟩) ∈ concatTuple n k x y := by
        have h := (agreesPrefix_concatTuple n k x y hm).2
        dsimp only [f]; split_ifs with hlt <;> simpa [hlt] using h
      have heq : ZFSet.sep (fun z ↦ ∃ j : Fin (n + k), j.val < m + 1 ∧
            z = ZFSet.pair (zfNat j.val) (f j)) (concatTuple n k x y) =
          insert (ZFSet.pair (zfNat m) (f ⟨m, hm⟩))
            (ZFSet.sep (fun z ↦ ∃ j : Fin (n + k), j.val < m ∧
              z = ZFSet.pair (zfNat j.val) (f j)) (concatTuple n k x y)) := by
        ext z
        rw [ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.mem_sep]
        constructor
        · rintro ⟨hz, j, hj, rfl⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hlt | he
          · exact .inr ⟨hz, j, hlt, rfl⟩
          · left; have : j = ⟨m, hm⟩ := Fin.ext he; rw [this]
        · rintro (rfl | ⟨hz, j, hj, rfl⟩)
          · exact ⟨hmem_m, ⟨m, hm⟩, Nat.lt_succ_self m, rfl⟩
          · exact ⟨hz, j, Nat.lt_succ_of_lt hj, rfl⟩
      rw [heq]; exact insert_mem hpair hprev
  have hcf : ZFSet.IsFunc (zfNat (n + k))
      (ZFSet.sUnion (ZFSet.range fun i ↦ ({f i} : ZFSet.{u}))) (concatTuple n k x y) :=
    tuple_func fun i ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_range.mpr ⟨i, rfl⟩,
      ZFSet.mem_singleton.mpr rfl⟩
  have heq_all : ZFSet.sep (fun z ↦ ∃ j : Fin (n + k), j.val < n + k ∧
        z = ZFSet.pair (zfNat j.val) (f j)) (concatTuple n k x y) = concatTuple n k x y := by
    ext z
    rw [ZFSet.mem_sep]
    refine ⟨And.left, fun hz ↦ ⟨hz, ?_⟩⟩
    obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hz)
    obtain ⟨j, rfl⟩ := index_cases hi
    have hveq : v = f j := (apply_eq_of_mem (isFunction_of_isFunc hcf) hz).symm.trans
      (tuple_apply (f := f) j)
    exact ⟨j, j.isLt, by rw [hveq]⟩
  rw [← heq_all]; exact hbuild (n + k) le_rfl

/-- Definability of `t = concatTuple n k x y` for fixed `y ∈ M.carrier`. -/
private theorem def_concatTuple_eq (n k : ℕ) (hy : y ∈ M.carrier) :
    Definable2 M.carrier fun t x ↦ t = concatTuple n k x y := by
  have hnk : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hag := def_agreesPrefix (M := M) n hy (n + k)
  have hd : Definable2 M.carrier fun t x ↦
      IsFunction t ∧ dom t = zfNat (n + k) ∧ agreesPrefix n y (n + k) t x := by
    have hfn : Definable1 M.carrier IsFunction :=
      (Delta0Pred.isFunction (TransitiveModel.trans (M := M.carrier))
        (TransitiveModel.nonempty (M := M.carrier)) 0).toDefinable
    zfdef [hfn, hag]
  exact hd.of_iff fun _ _ ↦ (eq_concatTuple_iff n k).symm

/-- `fiberSlice` preserves membership in `borel` (via `borel_min`). -/
theorem fiberSlice_borel (c : Construction M.carrier)
    (hym : y ∈ tuples M.carrier c.X (zfNat k))
    (hB : B ∈ borel M.carrier c.X (zfNat (n + k))) :
    fiberSlice c n k B y ∈ borel M.carrier c.X (zfNat n) := by
  have hX := c.mem_X
  have hn := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  have hk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega k)
  have hnk := TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega (n + k))
  have hTn := tuples_mem _ hX _ hn
  have hTnk := tuples_mem _ hX _ hnk
  have hcl := borel_closed hX hn
  let sub (A : ZFSet.{u}) := fiberSlice c n k A y
  have hsub_def : Definable2 M.carrier fun x A ↦ concatTuple n k x y ∈ A := by
    have hd_ct := def_concatTuple_eq (M := M) n k
      (TransitiveModel.trans (tuples_mem _ hX _ hk) hym)
    have hpair : Definable2 M.carrier fun x A ↦
        ∃ t ∈ M.carrier, t = concatTuple n k x y ∧ t ∈ A := by
      zfdef [hd_ct]
    exact hpair.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
       fun h ↦ ⟨concatTuple n k (ρ 0) y,
         concatTuple_mem n k (hρ 0) (TransitiveModel.trans (tuples_mem _ hX _ hk) hym), rfl, h⟩⟩
  have hsub_mem : ∀ A ∈ M.carrier, sub A ∈ M.carrier :=
    fun A hA ↦ sep_mem_of_definable (by zfdef [hsub_def]) hTn
  have hcyl : ∀ A ∈ cylinders M.carrier c.X (zfNat (n + k)),
      sub A ∈ borel M.carrier c.X (zfNat n) := by
    intro A hA
    obtain ⟨_, -, i, hi, j, hj, b, hb, heq⟩ := (mem_cylinders hX hnk).mp hA
    obtain ⟨idx, rfl⟩ := index_cases hi
    by_cases hlt : idx.val < n
    · have hi' : zfNat.{u} idx.val ∈ zfNat n := index_mem ⟨idx.val, hlt⟩
      have hsub_eq : sub A = ZFSet.sep (fun x ↦ apply (apply x (zfNat idx.val)) j = b)
          (tuples M.carrier c.X (zfNat n)) := by
        ext x
        rw [mem_fiberSlice, ZFSet.mem_sep]
        refine and_congr_right fun hx ↦ ?_
        have hct := concatTuple_mem_tuples hX hx hym
        rw [heq _ hct]
        change apply (apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
          if s.val < n then apply x (zfNat s.val) else apply y (zfNat (s.val - n)))
          (zfNat idx.val)) j = b ↔ _
        rw [tuple_apply (i := idx)]; simp [hlt]
      rw [hsub_eq]
      have hjm : j ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hj
      have hbm : b ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hb
      have him : zfNat.{u} idx.val ∈ M.carrier := TransitiveModel.trans hn hi'
      have hdef_sep : Definable1 M.carrier fun x ↦
          ∃ z ∈ M.carrier, z = apply x (zfNat idx.val) ∧ apply z j = b := by
        zfdef [def_app (V := M.carrier), app_mem (V := M.carrier)]
      have hAm : sub A ∈ M.carrier := hsub_eq ▸ sep_mem_of_definable
        (hdef_sep.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
           fun h ↦ ⟨apply (ρ 0) _, app_mem (ρ 0) (hρ 0) _ him, rfl, h⟩⟩) hTn
      exact cylinder_borel hX hn ((mem_cylinders hX hn).mpr
        ⟨hsub_eq ▸ hAm, ZFSet.sep_subset, zfNat idx.val, hi', j, hj, b, hb,
          fun x hx ↦ ZFSet.mem_sep.trans (and_iff_right hx)⟩)
    · by_cases hval : apply (apply y (zfNat (idx.val - n))) j = b
      · have hsub_eq : sub A = tuples M.carrier c.X (zfNat n) := by
          ext x
          rw [mem_fiberSlice]
          refine ⟨And.left, fun hx ↦ ⟨hx, ?_⟩⟩
          have hct := concatTuple_mem_tuples hX hx hym
          rw [heq _ hct]
          change apply (apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
            if s.val < n then apply x (zfNat s.val) else apply y (zfNat (s.val - n)))
            (zfNat idx.val)) j = b
          rw [tuple_apply (i := idx)]; simp [hlt, hval]
        rw [hsub_eq]; exact hcl.full
      · have hsub_eq : sub A = ∅ := by
          ext x
          rw [mem_fiberSlice]
          simp only [ZFSet.notMem_empty, iff_false, not_and]
          intro hx hmem
          have hct := concatTuple_mem_tuples hX hx hym
          rw [heq _ hct] at hmem
          have hdef_s :=
            tuple_apply (f := fun s : Fin (n + k) ↦
              if s.val < n then apply x (zfNat s.val) else apply y (zfNat (s.val - n))) idx
          change apply (apply (concatTuple n k x y) (zfNat idx.val)) j = b at hmem
          have hcat : apply (concatTuple n k x y) (zfNat idx.val) =
              apply y (zfNat (idx.val - n)) := by
            rw [concatTuple, hdef_s, ite_eq_right hlt]
          rw [hcat] at hmem
          exact hval hmem
        rw [hsub_eq]; exact hcl.empty
  let S := ZFSet.sep (fun A ↦ sub A ∈ borel M.carrier c.X (zfNat n))
    (powersetIn M.carrier (tuples M.carrier c.X (zfNat (n + k))))
  have hBm := borel_mem _ hX _ hn
  have hSdef : Definable1 M.carrier fun A ↦ sub A ∈ borel M.carrier c.X (zfNat n) := by
    have h1 : Definable1 M.carrier fun A ↦
        ∃ y₀ ∈ borel M.carrier c.X (zfNat n),
          ∀ x ∈ M.carrier, x ∈ y₀ ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧
            concatTuple n k x y ∈ A := by
      zfdef [hsub_def]
    exact h1.of_iff fun ρ hρ ↦ by
      constructor
      · rintro ⟨y₀, hy₀B, hall⟩
        have hy₀M := TransitiveModel.trans hBm hy₀B
        have heq : sub (ρ 0) = y₀ := ZFSet.ext fun x ↦
          ⟨fun hx ↦ (hall x (TransitiveModel.trans hTn (ZFSet.sep_subset hx))).mpr
              (mem_fiberSlice.mp hx),
           fun hx ↦ mem_fiberSlice.mpr
              ((hall x (TransitiveModel.trans hy₀M hx)).mp hx)⟩
        rwa [heq]
      · intro hb
        exact ⟨sub (ρ 0), hb, fun x _ ↦ mem_fiberSlice⟩
  have hSm : S ∈ M.carrier := sep_mem_of_definable hSdef (powersetIn_mem hTnk)
  have hSclosed : SigmaClosed M.carrier (tuples M.carrier c.X (zfNat (n + k))) S := by
    refine ⟨fun _ hA ↦ ((mem_powersetIn hTnk).mp (ZFSet.sep_subset hA)).2, ?_, ?_⟩
    · intro A hA
      have hAB := (ZFSet.mem_sep.mp hA).2
      have hAm := ((mem_powersetIn hTnk).mp (ZFSet.sep_subset hA)).1
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTnk).mpr
        ⟨neg_mem _ hTnk _ hAm, fun _ hz ↦ (mem_neg.mp hz).1⟩, ?_⟩
      have heq : sub (neg (tuples M.carrier c.X (zfNat (n + k))) A) =
          neg (tuples M.carrier c.X (zfNat n)) (sub A) := by
        ext x
        rw [mem_fiberSlice, mem_neg, mem_neg, mem_fiberSlice]
        constructor
        · rintro ⟨hx, -, hnA⟩; exact ⟨hx, fun ⟨_, h⟩ ↦ hnA h⟩
        · rintro ⟨hx, hno⟩
          exact ⟨hx, concatTuple_mem_tuples hX hx hym, fun h ↦ hno ⟨hx, h⟩⟩
      rw [heq]; exact hcl.compl _ hAB
    · intro C hCm hCS hCc
      refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTnk).mpr
        ⟨sUnion_mem hCm, fun _ hz ↦ by
          obtain ⟨A, hAC, hzA⟩ := ZFSet.mem_sUnion.mp hz
          exact ((mem_powersetIn hTnk).mp (ZFSet.sep_subset (hCS hAC))).2 hzA⟩, ?_⟩
      let F := ZFSet.pairSep (fun A z ↦ z = sub A) C (borel M.carrier c.X (zfNat n))
      have hFm : F ∈ M.carrier := by
        have hd : Definable2 M.carrier fun A z ↦
            ∀ x ∈ M.carrier, x ∈ z ↔ x ∈ tuples M.carrier c.X (zfNat n) ∧
              concatTuple n k x y ∈ A := by
          zfdef [hsub_def]
        exact pairSep_mem (hd.of_iff fun ρ hρ ↦ by
          dsimp only
          constructor
          · intro h
            have hsm : sub (ρ 0) ∈ M.carrier := hsub_mem (ρ 0) (hρ 0)
            exact ZFSet.ext fun x ↦
              ⟨fun hx ↦ mem_fiberSlice.mpr ((h x (TransitiveModel.trans (hρ 1) hx)).mp hx),
               fun hx ↦ (h x (TransitiveModel.trans hsm hx)).mpr (mem_fiberSlice.mp hx)⟩
          · intro heq x _; rw [heq]; exact mem_fiberSlice) hCm hBm
      have hFf : ZFSet.IsFunc C (borel M.carrier c.X (zfNat n)) F := by
        refine ⟨Filling.pairSep_subset, fun A hA ↦ ?_⟩
        exact ⟨sub A, Filling.pair_mem_pairSep.mpr ⟨hA, (ZFSet.mem_sep.mp (hCS hA)).2, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩
      have heq : sub (ZFSet.sUnion C) = ZFSet.sUnion (ran F) := by
        ext x
        rw [mem_fiberSlice, ZFSet.mem_sUnion, ZFSet.mem_sUnion]
        constructor
        · rintro ⟨hx, A, hAC, hmem⟩
          exact ⟨sub A, mem_ran.mpr ⟨A, Filling.pair_mem_pairSep.mpr
            ⟨hAC, (ZFSet.mem_sep.mp (hCS hAC)).2, rfl⟩⟩, mem_fiberSlice.mpr ⟨hx, hmem⟩⟩
        · rintro ⟨z, hz, hxz⟩
          obtain ⟨A, hA⟩ := mem_ran.mp hz
          obtain ⟨hAC, -, rfl⟩ := Filling.pair_mem_pairSep.mp hA
          obtain ⟨hx, hmem⟩ := mem_fiberSlice.mp hxz
          exact ⟨hx, A, hAC, hmem⟩
      rw [heq]
      exact hcl.join (ran F) (ran_mem hFm)
        (fun z hz ↦ by
          obtain ⟨A, hA⟩ := mem_ran.mp hz
          exact (ZFSet.pair_mem_prod.mp (hFf.1 hA)).2)
        (countable_range hCm hCc hFm hFf)
  have hcyl_S : cylinders M.carrier c.X (zfNat (n + k)) ⊆ S := fun A hA ↦
    ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTnk).mpr
      ⟨((mem_cylinders hX hnk).mp hA).1, ((mem_cylinders hX hnk).mp hA).2.1⟩, hcyl A hA⟩
  have hmem := (mem_generated (V := M.carrier) hTnk).mp hB
  exact (ZFSet.mem_sep.mp (hmem.2.2 S hSm hSclosed hcyl_S)).2

end TopologyByExample.Forcing.CaptureTheta
