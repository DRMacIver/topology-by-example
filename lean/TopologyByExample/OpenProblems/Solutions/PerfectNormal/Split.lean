/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Blocks
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.SplitOmega

/-!
# Splitting large sets while respecting the old block memberships

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

private def graphEntry (P r b x : ZFSet.{0}) : Prop :=
  ∃ V ∈ P, ZFSet.pair b V ∈ r ∧ x ∈ V

private theorem definable_graphEntry {M : Set ZFSet.{0}} [TransitiveModel M]
    {P r : ZFSet.{0}} (hP : P ∈ M) (hr : r ∈ M) (b x : ℕ) :
    Delta0Pred M (fun ρ => graphEntry P r (ρ b) (ρ x)) :=
  Delta0Pred.bex_const trans hP ((Delta0Pred.pair_mem_const trans nonempty hr (b + 1) 0).and
    (Delta0Pred.mem nonempty (x + 1) 0))

private theorem graphEntry_iff {B P r b x : ZFSet.{0}} (hf : ZFSet.IsFunc B P r) (hb : b ∈ B) :
    graphEntry P r b x ↔ x ∈ apply r b := by
  have hFun := isFunction_of_isFunc hf
  constructor
  · rintro ⟨V, _, hp, hx⟩
    exact (apply_eq_of_mem hFun hp).symm ▸ hx
  · intro hx
    exact ⟨apply r b, apply_mem_codomain hf hb,
      pair_apply_mem hFun ((dom_eq_of_isFunc hf).symm ▸ hb), hx⟩

/-- A new block supported on `a` can split every large guessed set up to `a` while
preserving finite determination on each old block. -/
theorem split_blocks {M : Set ZFSet.{0}} [TransitiveModel M] {a r D : ZFSet.{0}}
    (ha : a ∈ aleph1In M) (hr : r ∈ M)
    (hf : ZFSet.IsFunc a (powersetIn M (aleph1In M)) r)
    (hcover : ∀ b ∈ a, b ∈ apply r b) (hrsub : ∀ b ∈ a, apply r b ⊆ a)
    (hd : D ∈ M) (hdf : ZFSet.IsFunc (aleph1In M) (powersetIn M (aleph1In M)) D)
    (hdsub : ∀ i ∈ aleph1In M, apply D i ⊆ i) :
    ∃ U ∈ M, U ⊆ a ∧ Decided a r U ∧ ∀ i ∈ insert a a,
      Large a r (apply D i) → Large a r (apply D i ∩ U) ∧ Large a r (apply D i \ U) := by
  classical
  have haM := trans aleph1In_mem ha
  let P := powersetIn M (aleph1In M)
  have hPM : P ∈ M := powersetIn_mem aleph1In_mem
  let I := insert a a
  have hI := isLimitOrdinal_aleph1In.2.2 a ha
  have hIM : I ∈ M := trans aleph1In_mem hI
  have hiκ {i : ZFSet.{0}} (hi : i ∈ I) : i ∈ aleph1In M :=
    isOrdinal_aleph1In.isTransitive _ hI hi
  have hiSub {i : ZFSet.{0}} (hi : i ∈ I) : i ⊆ a := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact fun _ h => h
    · exact (isOrdinal_aleph1In.mem ha).isTransitive _ hi
  obtain ⟨f, hfM, hfi⟩ := isCountableIn_of_mem_aleph1In ha
  let index (b : ZFSet.{0}) : ℕ :=
    if h : apply f b ∈ ZFSet.omega then (mem_omega_iff.mp h).choose else 0
  have hIndex {b : ZFSet.{0}} (hb : b ∈ a) : apply f b = zfNat (index b) := by
    dsimp only [index]
    rw [dite_eq_left (apply_mem_codomain hfi.1 hb)]
    exact (mem_omega_iff.mp (apply_mem_codomain hfi.1 hb)).choose_spec
  have hIndexPair {b : ZFSet.{0}} (hb : b ∈ a) : ZFSet.pair b (zfNat (index b)) ∈ f := by
    rw [← hIndex hb]
    exact pair_apply_mem (isFunction_of_isFunc hfi.1) ((dom_eq_of_isFunc hfi.1).symm ▸ hb)
  have hIndexEq {b j : ZFSet.{0}} (hbj : ZFSet.pair b j ∈ f) (hb : b ∈ a) :
      j = zfNat (index b) :=
    (apply_eq_of_mem (isFunction_of_isFunc hfi.1) hbj).symm.trans (hIndex hb)
  let early (n : ℕ) : Set ZFSet.{0} := {b | b ∈ a ∧ index b ≤ n}
  have hEarlySub (n : ℕ) : early n ⊆ a.toSet := fun _ hb => hb.1
  have hEarlyFinite (n : ℕ) : (early n).Finite := by
    let value (i : Fin (n + 1)) : ℕ := i.val
    have hRange : Set.MapsTo index (early n) (Set.range value) := fun b hb =>
      ⟨⟨index b, Nat.lt_succ_of_le hb.2⟩, rfl⟩
    refine (Set.finite_range value).of_injOn hRange fun b hb c hc e => ?_
    exact hfi.apply_inj hb.1 hc.1
      ((hIndex hb.1).trans ((congrArg zfNat e).trans (hIndex hc.1).symm))
  let label (x k : ZFSet.{0}) : Prop :=
    ∃ b ∈ a, ZFSet.pair b k ∈ f ∧ graphEntry P r b x ∧
      ∀ c ∈ a, ∀ j ∈ k, ZFSet.pair c j ∈ f → ¬ graphEntry P r c x
  have hLabelDef (x k : ℕ) : Delta0Pred M (fun ρ => label (ρ x) (ρ k)) :=
    Delta0Pred.bex_const trans haM ((Delta0Pred.pair_mem_const trans nonempty hfM 0 (k + 1)).and
      ((definable_graphEntry hPM hr 0 (x + 1)).and
        (Delta0Pred.ball_const trans haM (Delta0Pred.ball trans (k + 2)
          ((Delta0Pred.pair_mem_const trans nonempty hfM 1 0).imp
            (definable_graphEntry hPM hr 1 (x + 3)).not)))))
  have hLabelNat {x : ZFSet.{0}} {n : ℕ} : label x (zfNat n) ↔
      ∃ b ∈ a, index b = n ∧ x ∈ apply r b ∧ ∀ c ∈ a, index c < n → x ∉ apply r c := by
    constructor
    · rintro ⟨b, hb, hbn, hxb, hmin⟩
      refine ⟨b, hb, zfNat_injective (hIndexEq hbn hb).symm, (graphEntry_iff hf hb).mp hxb,
        fun c hc hcn hxc => hmin c hc _ (zfNat_mem_iff.mpr hcn) (hIndexPair hc)
          ((graphEntry_iff hf hc).mpr hxc)⟩
    · rintro ⟨b, hb, rfl, hxb, hmin⟩
      refine ⟨b, hb, hIndexPair hb, (graphEntry_iff hf hb).mpr hxb, fun c hc j hj hcj hxc => ?_⟩
      rw [hIndexEq hcj hc] at hj
      exact hmin c hc (zfNat_mem_iff.mp hj) ((graphEntry_iff hf hc).mp hxc)
  have hLabelEx {x : ZFSet.{0}} (hx : x ∈ a) : ∃ n : ℕ, label x (zfNat n) := by
    have hex : ∃ n, ∃ b ∈ a, index b = n ∧ x ∈ apply r b :=
      ⟨index x, x, hx, rfl, hcover x hx⟩
    obtain ⟨b, hb, hbn, hxb⟩ := Nat.find_spec hex
    exact ⟨Nat.find hex, hLabelNat.mpr ⟨b, hb, hbn, hxb, fun c hc hcn hxc =>
      (Nat.not_lt_of_ge (Nat.find_min' hex ⟨c, hc, rfl, hxc⟩)) hcn⟩⟩
  have hLabelUnique {x : ZFSet.{0}} {n m : ℕ} (hn : label x (zfNat n)) (hm : label x (zfNat m)) :
      n = m := by
    obtain ⟨b, hb, rfl, hxb, hminb⟩ := hLabelNat.mp hn
    obtain ⟨c, hc, rfl, hxc, hminc⟩ := hLabelNat.mp hm
    rcases lt_trichotomy (index b) (index c) with h | h | h
    · exact (hminc b hb h hxb).elim
    · exact h
    · exact (hminb c hc h hxc).elim
  let labels (i k : ZFSet.{0}) : Prop := ∃ x ∈ a, graphEntry P D i x ∧ label x k
  have hLabelsDef : Definable2 M labels :=
    (Delta0Pred.bex_const trans haM
      ((definable_graphEntry hPM hd 1 0).and (hLabelDef 0 2))).toDefinable
  obtain ⟨S, hSM, hSsub, hSplit⟩ := split_omega_family hIM ⟨a, ZFSet.mem_insert a a⟩
    (isCountableIn_of_mem_aleph1In hI) hLabelsDef
  let U := ZFSet.sep (fun x => ∃ k ∈ S, label x k) a
  have hUDef : Definable1 M (fun x => ∃ k ∈ S, label x k) :=
    (Delta0Pred.bex_const trans hSM (hLabelDef 1 0)).toDefinable
  have hUM : U ∈ M := sep_mem_of_definable hUDef haM
  have hU {x : ZFSet.{0}} {n : ℕ} (hx : x ∈ a) (hn : label x (zfNat n)) :
      x ∈ U ↔ zfNat n ∈ S := by
    constructor
    · intro hxU
      obtain ⟨k, hkS, hkL⟩ := (ZFSet.mem_sep.mp hxU).2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSsub hkS)
      rwa [hLabelUnique hkL hn] at hkS
    · intro hnS
      exact ZFSet.mem_sep.mpr ⟨hx, zfNat n, hnS, hn⟩
  refine ⟨U, hUM, ZFSet.sep_subset, ?_, ?_⟩
  · intro b hb
    refine ⟨early (index b), hEarlyFinite _, hEarlySub _, fun x hxb y hyb hAgree => ?_⟩
    have hx := hrsub b hb hxb
    have hy := hrsub b hb hyb
    obtain ⟨n, hxn⟩ := hLabelEx hx
    obtain ⟨c, hc, hcn, hxc, hBefore⟩ := hLabelNat.mp hxn
    have hnb : n ≤ index b := le_of_not_gt fun h => hBefore b hb h hxb
    have hyn : label y (zfNat n) := hLabelNat.mpr
      ⟨c, hc, hcn, (hAgree c ⟨hc, hcn ▸ hnb⟩).mp hxc, fun d hd hdn hyd =>
        hBefore d hd hdn ((hAgree d ⟨hd, hdn.le.trans hnb⟩).mpr hyd)⟩
    exact (hU hx hxn).trans (hU hy hyn).symm
  · intro i hi hLarge
    have hDsub : apply D i ⊆ a := (hdsub i (hiκ hi)).trans (hiSub hi)
    have hWide : ∀ k ∈ ZFSet.omega, ∃ j ∈ ZFSet.omega, k ∈ j ∧ labels i j := by
      intro k hk
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨x, hxD, hAvoid⟩ := hLarge (early n) (hEarlyFinite n) (hEarlySub n)
      obtain ⟨m, hm⟩ := hLabelEx (hDsub hxD)
      obtain ⟨b, hb, hbm, hxb, _⟩ := hLabelNat.mp hm
      have hnm : n < m := lt_of_not_ge fun h => hAvoid b ⟨hb, hbm ▸ h⟩ hxb
      exact ⟨zfNat m, zfNat_mem_omega m, zfNat_mem_iff.mpr hnm,
        x, hDsub hxD, (graphEntry_iff hdf (hiκ hi)).mpr hxD, hm⟩
    obtain ⟨hLeft, hRight⟩ := hSplit i hi hWide
    have hWitness {B : Set ZFSet.{0}} (hB : B ⊆ a.toSet) {n m : ℕ}
        (hBound : ∀ b ∈ B, index b ≤ n) (hm : n < m) (hmL : labels i (zfNat m)) :
        ∃ x ∈ apply D i, (x ∈ U ↔ zfNat m ∈ S) ∧ ∀ b ∈ B, x ∉ apply r b := by
      obtain ⟨x, hx, hxD, hxm⟩ := hmL
      obtain ⟨_, _, _, _, hBefore⟩ := hLabelNat.mp hxm
      exact ⟨x, (graphEntry_iff hdf (hiκ hi)).mp hxD, hU hx hxm,
        fun b hb => hBefore b (hB hb) ((hBound b hb).trans_lt hm)⟩
    constructor
    · intro B hBF hB
      obtain ⟨n, hBound⟩ := (hBF.image index).bddAbove
      obtain ⟨k, hk, hnk, hkL⟩ := hLeft (zfNat n) (zfNat_mem_omega n)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (hSsub hk)
      obtain ⟨x, hx, hxu, hAvoid⟩ := hWitness hB
        (fun b hb => hBound (Set.mem_image_of_mem _ hb)) (zfNat_mem_iff.mp hnk) hkL
      exact ⟨x, ZFSet.mem_inter.mpr ⟨hx, hxu.mpr hk⟩, hAvoid⟩
    · intro B hBF hB
      obtain ⟨n, hBound⟩ := (hBF.image index).bddAbove
      obtain ⟨k, hk, hnk, hkL, hkS⟩ := hRight (zfNat n) (zfNat_mem_omega n)
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨x, hx, hxu, hAvoid⟩ := hWitness hB
        (fun b hb => hBound (Set.mem_image_of_mem _ hb)) (zfNat_mem_iff.mp hnk) hkL
      exact ⟨x, ZFSet.mem_sdiff.mpr ⟨hx, fun hxU => hkS (hxu.mp hxU)⟩, hAvoid⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
