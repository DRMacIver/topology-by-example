/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.AxiomsReals
public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# A tower of length `ω₁` from the continuum hypothesis

Under the continuum hypothesis a transitive model contains a tower of length `ω₁`. The recursion
splits an infinite set into two infinite halves at each step and uses an enumeration of the infinite
subsets of `ω`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Build pairs `(x_n, y_n) ∈ S × S` with `x_0 < y_0 < x_1 < y_1 < ...`. -/
private def splitPairStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (S n r : ZFSet.{u}) : ZFSet.{u} :=
  let x := leastMemAbove S (lastBound M ∅ n r)
  ZFSet.pair x (leastMemAbove S x)

private theorem definable3_splitPairStep {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSsub1 : S ⊆ aleph1In M) :
    Definable3 M (fun n r y => y = splitPairStep M S n r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hB := definable3_lastBound (M := M) (TransitiveModel.empty_mem M)
  have hL := definable2_leastMemAbove hSM hSsub1
  have hFull : Definable3 M (fun n r y =>
      ∃ base ∈ M, base = lastBound M ∅ n r ∧
        ∃ x ∈ M, x = leastMemAbove S base ∧
          ∃ z ∈ M, z = leastMemAbove S x ∧ y = ZFSet.pair x z) :=
    (DefinablePred.ex
      ((hB.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
        (DefinablePred.ex
          ((hL.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hL.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (Delta0Pred.isPair hTrans hNe 1 0 5).toDefinable)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hFull.of_iff fun ρ hρ => ?_
  exact ⟨fun ⟨_, _, rfl, _, _, rfl, _, _, rfl, hy⟩ => hy,
    fun hy => ⟨_, lastBound_mem (TransitiveModel.empty_mem M) (hρ 0) (hρ 1), rfl,
      _, leastMemAbove_mem hSM hSsub1, rfl, _, leastMemAbove_mem hSM hSsub1, rfl, hy⟩⟩

/-- Every infinite subset `S ⊆ ω` in `M` splits into two disjoint infinite subsets `S₀, S₁ ∈ M`. -/
theorem exists_disjoint_infinite_split {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSinf : IsInfiniteSubOmega S) :
    ∃ S₀ ∈ M, ∃ S₁ ∈ M, S₀ ⊆ S ∧ S₁ ⊆ S ∧ S₀ ∩ S₁ = ∅ ∧
      IsInfiniteSubOmega S₀ ∧ IsInfiniteSubOmega S₁ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSsub1 : S ⊆ aleph1In M := fun x hx => omega_subset_aleph1In (hSinf.1 hx)
  let pairStep := splitPairStep M S
  have hGM : ∀ n ∈ M, ∀ r ∈ M, pairStep n r ∈ M := fun _ _ _ _ =>
    TransitiveModel.pair_mem (leastMemAbove_mem hSM hSsub1) (leastMemAbove_mem hSM hSsub1)
  let G := wfRecGraph pairStep ZFSet.omega
  have hGM_mem : G ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_splitPairStep hSM hSsub1) hW
    have heq : G = restrict f ZFSet.omega := by
      ext p; dsimp only [G]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨n, hn, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨haf.apply_eq hnd ▸ pair_apply_mem haf.1 hnd, n, hn, wfRec pairStep n, rfl⟩
      · rintro ⟨hpf, n, hn, w, rfl⟩
        have hnd := haf.2.1.mem_trans hn hdom
        exact ⟨n, hn, ((apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hnd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM hW
  have hGprops : ∀ n : ℕ, ∃ x y, wfRec pairStep (zfNat.{u} n) = ZFSet.pair x y ∧
      x ∈ S ∧ y ∈ S ∧ x ∈ y ∧
      ∀ k, n = k + 1 → ∀ x' y', wfRec pairStep (zfNat.{u} k) = ZFSet.pair x' y' → y' ∈ x := by
    intro n
    induction n with
    | zero =>
      change ∃ x y, wfRec pairStep ∅ = ZFSet.pair x y ∧ _
      rw [wfRec_eq]; dsimp only [pairStep, splitPairStep, lastBound]; simp only [↓reduceIte]
      have h1 := leastMemAbove_spec hSsub1 (hSinf.2 ∅ ZFSet.omega_zero)
      have h2 := leastMemAbove_spec hSsub1 (hSinf.2 _ (hSinf.1 h1.1))
      exact ⟨leastMemAbove S ∅, leastMemAbove S (leastMemAbove S ∅), rfl, h1.1, h2.1, h2.2,
        fun k hk => by omega⟩
    | succ k ih =>
      obtain ⟨x', y', hxy', hx'S, hy'S, _, _⟩ := ih
      have hsn : zfNat.{u} (k + 1) = insert (zfNat.{u} k) (zfNat.{u} k) := rfl
      have hne : insert (zfNat.{u} k) (zfNat.{u} k) ≠ (∅ : ZFSet.{u}) := fun h =>
        ZFSet.notMem_empty _ (h ▸ ZFSet.mem_insert _ _)
      have hex : ∃ m ∈ insert (zfNat.{u} k) (zfNat.{u} k),
          insert (zfNat.{u} k) (zfNat.{u} k) = insert m m :=
        ⟨zfNat.{u} k, ZFSet.mem_insert _ _, rfl⟩
      have hch : Classical.choose hex = zfNat.{u} k := by
        rcases ZFSet.mem_insert_iff.mp (Classical.choose_spec hex).1 with h | h
        · exact h
        · rcases ZFSet.mem_insert_iff.mp
            ((Classical.choose_spec hex).2 ▸ ZFSet.mem_insert (zfNat.{u} k) (zfNat.{u} k)) with
            h' | h'
          · exact h'.symm
          · exact (ZFSet.mem_asymm h h').elim
      have hbaseEq : lastBound M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) = y' := by
        dsimp only [lastBound]
        split_ifs with h0
        · exact (hne h0).elim
        · rw [hch]
          have hsep : ZFSet.sep (fun b => ∃ a ∈ aleph1In M,
              ZFSet.pair (zfNat.{u} k) (ZFSet.pair a b) ∈
                wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k))) (aleph1In M) = {y'} := by
            ext b; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
            constructor
            · rintro ⟨_, a, _, hmem⟩
              obtain ⟨m, _, hpair⟩ := mem_wfRecGraph.mp hmem
              obtain ⟨rfl, hval⟩ := ZFSet.pair_inj.mp hpair
              exact (ZFSet.pair_inj.mp (hxy' ▸ hval)).2
            · rintro rfl
              exact ⟨hSsub1 hy'S, x', hSsub1 hx'S,
                mem_wfRecGraph.mpr ⟨zfNat.{u} k, ZFSet.mem_insert _ _, hxy' ▸ rfl⟩⟩
          rw [hsep, ZFSet.sUnion_singleton]
      rw [hsn, wfRec_eq]
      change ∃ x y, ZFSet.pair (leastMemAbove S (lastBound M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))
        (leastMemAbove S (leastMemAbove S (lastBound M ∅ (insert (zfNat.{u} k) (zfNat.{u} k))
          (wfRecGraph pairStep (insert (zfNat.{u} k) (zfNat.{u} k)))))) = ZFSet.pair x y ∧ _
      rw [hbaseEq]
      have h1 := leastMemAbove_spec hSsub1 (hSinf.2 y' (hSinf.1 hy'S))
      have h2 := leastMemAbove_spec hSsub1 (hSinf.2 _ (hSinf.1 h1.1))
      refine ⟨leastMemAbove S y', leastMemAbove S (leastMemAbove S y'), rfl, h1.1, h2.1, h2.2,
        fun k' hk' x'' y'' hxy'' => ?_⟩
      obtain rfl : k' = k := Nat.succ.inj hk'.symm
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hxy''.symm.trans hxy')
      exact h1.2
  -- Define `S₀ = { x ∈ S | ∃ n ∈ ω, ∃ y ∈ S, (n, (x, y)) ∈ G }` and `S₁ = { y ∈ S | ... }`.
  let S₀ := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S, ZFSet.pair n (ZFSet.pair x y) ∈ G) S
  let S₁ := ZFSet.sep (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S, ZFSet.pair n (ZFSet.pair x y) ∈ G) S
  have hS₀M : S₀ ∈ M := by
    have hP : Definable1 M (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S,
        ∃ u ∈ M, u = ZFSet.pair x y ∧ ZFSet.pair n u ∈ G) :=
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hSM
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 3 1 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 2 0).toDefinable)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun x => ∃ n ∈ ZFSet.omega, ∃ y ∈ S,
        ZFSet.pair n (ZFSet.pair x y) ∈ G) :=
      hP.of_iff fun ρ hρ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun hy =>
          ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
           fun hm => ⟨_, TransitiveModel.pair_mem (hρ 0) (hTrans hSM hy), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hSM
  have hS₁M : S₁ ∈ M := by
    have hP : Definable1 M (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S,
        ∃ u ∈ M, u = ZFSet.pair x y ∧ ZFSet.pair n u ∈ G) :=
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hSM
        (DefinablePred.ex ((Delta0Pred.isPair hTrans hNe 1 3 0).toDefinable.and
          (Delta0Pred.pair_mem_const hTrans hNe hGM_mem 2 0).toDefinable)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun y => ∃ n ∈ ZFSet.omega, ∃ x ∈ S,
        ZFSet.pair n (ZFSet.pair x y) ∈ G) :=
      hP.of_iff fun ρ hρ => exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun x => and_congr_right fun hx =>
          ⟨fun ⟨u, _, hu, hm⟩ => hu ▸ hm,
           fun hm => ⟨_, TransitiveModel.pair_mem (hTrans hSM hx) (hρ 0), rfl, hm⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hSM
  have hmono : ∀ m n : ℕ, m < n →
      ∀ x₁ y₁ x₂ y₂, wfRec pairStep (zfNat.{u} m) = ZFSet.pair x₁ y₁ →
        wfRec pairStep (zfNat.{u} n) = ZFSet.pair x₂ y₂ → y₁ ∈ x₂ := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ k ih =>
      intro x₁ y₁ x₂ y₂ h1 h2
      obtain ⟨xa, ya, hka, hxaS, hyaS, hxaya, hstep⟩ := hGprops (k + 1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h2.symm.trans hka)
      rcases Nat.lt_succ_iff_lt_or_eq.mp hmn with hlt | rfl
      · obtain ⟨xb, yb, hkb, _, hybS, hxbyb, _⟩ := hGprops k
        have hy₁xb : y₁ ∈ xb := ih hlt x₁ y₁ xb yb h1 hkb
        have hy₁yb : y₁ ∈ yb :=
          (isOrdinal_omega.mem (hSinf.1 hybS)).isTransitive.mem_trans hy₁xb hxbyb
        exact (isOrdinal_omega.mem (hSinf.1 hxaS)).isTransitive.mem_trans hy₁yb
          (hstep k rfl xb yb hkb)
      · exact hstep m rfl x₁ y₁ h1
  have hdisj : S₀ ∩ S₁ = ∅ := by
    ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false]
    rintro ⟨h0, h1⟩
    obtain ⟨_, n₁, hn₁, y₁, _, hm₁⟩ := ZFSet.mem_sep.mp h0
    obtain ⟨_, n₂, hn₂, x₂, _, hm₂⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
    obtain ⟨_, _, hp₁⟩ := mem_wfRecGraph.mp hm₁
    obtain ⟨rfl, hv₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨_, _, hp₂⟩ := mem_wfRecGraph.mp hm₂
    obtain ⟨rfl, hv₂⟩ := ZFSet.pair_inj.mp hp₂
    obtain ⟨xa₁, ya₁, hka₁, _, hya₁S, hxy₁, _⟩ := hGprops k₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv₁.trans hka₁)
    obtain ⟨xa₂, ya₂, hka₂, _, hya₂S, hxy₂, _⟩ := hGprops k₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hv₂.trans hka₂)
    rcases lt_trichotomy k₁ k₂ with hlt | rfl | hgt
    · have hy₁x₂ := hmono k₁ k₂ hlt z y₁ x₂ z hka₁ hka₂
      have h1' := (isOrdinal_omega.mem (hSinf.1 hya₂S)).isTransitive.mem_trans hy₁x₂ hxy₂
      exact ZFSet.mem_asymm hxy₁ h1'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hka₁.symm.trans hka₂)
      exact ZFSet.mem_irrefl _ hxy₁
    · exact ZFSet.mem_irrefl _ (hmono k₂ k₁ hgt x₂ z z y₁ hka₂ hka₁)
  have hge : ∀ n : ℕ, ∀ x y, wfRec pairStep (zfNat.{u} n) = ZFSet.pair x y →
      zfNat.{u} n ⊆ x := by
    intro n
    induction n with
    | zero => intro _ _ _; exact ZFSet.empty_subset _
    | succ k ih =>
      intro x y hxy z hz
      obtain ⟨x', y', hxy', hx'S, hy'S, hx'y', _⟩ := hGprops k
      obtain ⟨x₂, y₂, hk2, hx₂S, _, _, hstep⟩ := hGprops (k + 1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hxy.symm.trans hk2)
      have hy'x : y' ∈ x := hstep k rfl x' y' hxy'
      have hx'x : x' ∈ x := (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans hx'y' hy'x
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzk
      · rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem (zfNat_mem_omega k))
            (isOrdinal_omega.mem (hSinf.1 hx'S)) with hl | he | hg
        · exact (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans hl hx'x
        · rwa [he]
        · exact (ZFSet.mem_irrefl _ (ih x' y' hxy' hg)).elim
      · exact (isOrdinal_omega.mem (hSinf.1 hx₂S)).isTransitive.mem_trans (ih x' y' hxy' hzk) hx'x
  refine ⟨S₀, hS₀M, S₁, hS₁M, ZFSet.sep_subset, ZFSet.sep_subset, hdisj,
    ⟨fun x hx => hSinf.1 (ZFSet.sep_subset hx), fun N hN => ?_⟩,
    ⟨fun y hy => hSinf.1 (ZFSet.sep_subset hy), fun N hN => ?_⟩⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨x, y, hk, hxS, hyS, _, _⟩ := hGprops (k + 1)
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hxS, zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), y, hyS,
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), hk ▸ rfl⟩⟩,
      hge (k + 1) x y hk (ZFSet.mem_insert _ _)⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨x, y, hk, hxS, hyS, hxy, _⟩ := hGprops (k + 1)
    exact ⟨y, ZFSet.mem_sep.mpr ⟨hyS, zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), x, hxS,
      mem_wfRecGraph.mpr ⟨zfNat.{u} (k + 1), zfNat_mem_omega (k + 1), hk ▸ rfl⟩⟩,
      (isOrdinal_omega.mem (hSinf.1 hyS)).isTransitive.mem_trans
        (hge (k + 1) x y hk (ZFSet.mem_insert _ _)) hxy⟩

/-- Candidate predicate for `towerBuildStep`: `ξ ∈ ω₁^M` indexes an infinite subset `a = e(ξ)` of
`ω` strictly almost below every earlier stage in `r` and not almost containing `e(α)` when `e(α)`
is infinite. -/
private def towerBuildGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (e α r ξ : ZFSet.{u}) : Prop :=
  ξ ∈ aleph1In M ∧
  ∃ a ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair ξ a ∈ e ∧
    IsInfiniteSubOmega a ∧
    (∀ β ∈ α, ∀ b ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair β b ∈ r →
      AlmostSubset a b ∧ ¬ AlmostSubset b a) ∧
    (∀ c ∈ TransitiveModel.powersetIn M ZFSet.omega, ZFSet.pair α c ∈ e →
      IsInfiniteSubOmega c → ¬ AlmostSubset c a)

/-- Recursive step for building a tower of length `ω₁^M` under `CH` using a surjection
`e : ω₁^M ↠ 𝒫^M(ω)`. -/
private def towerBuildStep (M : Set ZFSet.{u}) [TransitiveModel M]
    (e α r : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if h : ∃ ξ, towerBuildGood M e α r ξ then
    let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
  else ∅

private theorem towerBuildStep_mem {e α r : ZFSet.{u}}
    (heFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e) :
    towerBuildStep M e α r ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M :=
    TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  dsimp only [towerBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
    change apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet ∈ M
    rw [hminEq]
    exact hTrans hPowW (apply_mem_codomain heFunc hξ₀.1)
  · exact TransitiveModel.empty_mem M

private theorem towerBuildStep_spec {e α r : ZFSet.{u}}
    (h : ∃ ξ, towerBuildGood M e α r ξ) :
    ∃ ξ, towerBuildGood M e α r ξ ∧ towerBuildStep M e α r = apply e ξ := by
  dsimp only [towerBuildStep]
  split_ifs
  let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e α r ξ ∧ γ = ξ.rank }
  have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
  obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
  have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
    rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
  exact ⟨ξ₀, hξ₀, hminEq ▸ rfl⟩

private theorem definable3_towerBuildStep {e : ZFSet.{u}} (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) e) :
    Definable3 M (fun α r y => y = towerBuildStep M e α r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  have hInf : ∀ i, Delta0Pred M (fun ρ => IsInfiniteSubOmega (ρ i)) := fun i =>
    (Delta0Pred.ball hTrans i (Delta0Pred.mem_const hW 0)).and
      (Delta0Pred.ball_const hTrans hW (Delta0Pred.bex hTrans (i + 1) (Delta0Pred.mem hNe 1 0)))
  have hAlm : ∀ i j, Delta0Pred M (fun ρ => AlmostSubset (ρ i) (ρ j)) := fun i j =>
    Delta0Pred.bex_const hTrans hW (Delta0Pred.ball hTrans (i + 1)
      ((Delta0Pred.mem hNe 1 0).imp (Delta0Pred.mem hNe 0 (j + 2))))
  -- Predicate `towerBuildGood M e (ρ 1) (ρ 2) (ρ 0)`:
  have hGood : Delta0Pred M (fun ρ => towerBuildGood M e (ρ 1) (ρ 2) (ρ 0)) :=
    (Delta0Pred.mem_const aleph1In_mem 0).and
      (Delta0Pred.bex_const hTrans hPowW
        ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).and
          ((hInf 0).and
            ((Delta0Pred.ball hTrans 2
              (Delta0Pred.ball_const hTrans hPowW
                ((Delta0Pred.pair_mem hTrans hNe 1 0 5).imp
                  ((hAlm 2 0).and (hAlm 0 2).not)))).and
             (Delta0Pred.ball_const hTrans hPowW
               ((Delta0Pred.pair_mem_const hTrans hNe heM 3 0).imp
                 ((hInf 0).imp (hAlm 0 1).not)))))))
  -- `ρ 0 = α, ρ 1 = r, ρ 2 = y`: either least good `ξ ∈ ω₁` with `(ξ, y) ∈ e`, or none and `y = ∅`.
  have hCase1 : Delta0Pred M (fun ρ =>
      ∃ ξ ∈ aleph1In M, towerBuildGood M e (ρ 0) (ρ 1) ξ ∧
        (∀ ζ ∈ ξ, ¬ towerBuildGood M e (ρ 0) (ρ 1) ζ) ∧
        ZFSet.pair ξ (ρ 2) ∈ e) :=
    Delta0Pred.bex_const hTrans aleph1In_mem
      ((hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).and
        ((Delta0Pred.ball hTrans 0
          (hGood.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).not).and
         (Delta0Pred.pair_mem_const hTrans hNe heM 0 3)))
  have hCase2 : Delta0Pred M (fun ρ =>
      (∀ ξ ∈ aleph1In M, ¬ towerBuildGood M e (ρ 0) (ρ 1) ξ) ∧ ρ 2 = ∅) :=
    (Delta0Pred.ball_const hTrans aleph1In_mem
      (hGood.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2)
  refine (hCase1.or hCase2).toDefinable.of_iff fun ρ _ => ?_
  dsimp only [towerBuildStep]
  split_ifs with h
  · let R : Set Ordinal.{u} := { γ | ∃ ξ, towerBuildGood M e (ρ 0) (ρ 1) ξ ∧ γ = ξ.rank }
    have hRne : R.Nonempty := let ⟨ξ, hξ⟩ := h; ⟨ξ.rank, ξ, hξ, rfl⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R hRne
    have hminEq : (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet = ξ₀ := by
      rw [hξ₀r, (isOrdinal_aleph1In.mem hξ₀.1).toZFSet_rank_eq]
    change _ ↔ ρ 2 = apply e (WellFounded.min (wellFounded_lt (α := Ordinal.{u})) R hRne).toZFSet
    rw [hminEq]
    constructor
    · rintro (⟨ξ, _, hξG, hmin, hpair⟩ | ⟨hno, _⟩)
      · have hξeq : ξ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hξG.1)
              (isOrdinal_aleph1In.mem hξ₀.1) with hlt | heq | hgt
          · exact (WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
              ⟨ξ, hξG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hlt)).elim
          · exact heq
          · exact (hmin ξ₀ hgt hξ₀).elim
        rw [hξeq] at hpair
        exact (apply_eq_of_mem (isFunction_of_isFunc heFunc) hpair).symm
      · exact (hno ξ₀ hξ₀.1 hξ₀).elim
    · intro heq; rw [heq]; left
      refine ⟨ξ₀, hξ₀.1, hξ₀, fun ζ hζ hζG => ?_,
        pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hξ₀.1)⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
        ⟨ζ, hζG, rfl⟩ (hξ₀r ▸ ZFSet.rank_lt_of_mem hζ)
  · constructor
    · rintro (⟨ξ, _, hξG, _, _⟩ | ⟨_, heq⟩)
      · exact (h ⟨ξ, hξG⟩).elim
      · exact heq
    · intro heq; right
      exact ⟨fun ξ _ hξG => h ⟨ξ, hξG⟩, heq⟩

/-- Maximum of two natural numbers in `ZFSet.omega`. -/
theorem omega_max {N₀ N₁ : ZFSet.{u}} (hN₀ : N₀ ∈ ZFSet.omega) (hN₁ : N₁ ∈ ZFSet.omega) :
    ∃ N ∈ ZFSet.omega, (∀ x ∈ ZFSet.omega, N ∈ x → N₀ ∈ x ∧ N₁ ∈ x) := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hN₀)
      (isOrdinal_omega.mem hN₁) with hlt | rfl | hgt
  · exact ⟨N₁, hN₁, fun x hx hN₁x =>
      ⟨(isOrdinal_omega.mem hx).isTransitive.mem_trans hlt hN₁x, hN₁x⟩⟩
  · exact ⟨N₀, hN₀, fun _ _ h => ⟨h, h⟩⟩
  · exact ⟨N₀, hN₀, fun x hx hN₀x =>
      ⟨hN₀x, (isOrdinal_omega.mem hx).isTransitive.mem_trans hgt hN₀x⟩⟩

theorem almostSubset_trans {a b c : ZFSet.{u}} (ha : a ⊆ ZFSet.omega)
    (hab : AlmostSubset a b) (hbc : AlmostSubset b c) : AlmostSubset a c := by
  obtain ⟨N₀, hN₀, h0⟩ := hab
  obtain ⟨N₁, hN₁, h1⟩ := hbc
  obtain ⟨N, hN, hmax⟩ := omega_max hN₀ hN₁
  exact ⟨N, hN, fun x hx hNx =>
    h1 x (h0 x hx (hmax x (ha hx) hNx).1) (hmax x (ha hx) hNx).2⟩

/-- `CH` implies `𝔱 = ℵ₁` inside `M`: under a surjection `ω₁^M ↠ 𝒫^M(ω)`, transfinite recursion
of length `ω₁^M` builds a strictly `⊆*`-decreasing tower diagonalizing against every infinite subset
of `ω` in `M`. -/
theorem chIn_implies_towerNumberEqAleph1In (hCH : CHIn M) : TowerNumberEqAleph1In M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  obtain ⟨e, heM, heFunc, heSurj⟩ := chIn_iff_hasSurjectionIn.mp hCH
  have heFn := isFunction_of_isFunc heFunc
  have heDom := dom_eq_of_isFunc heFunc
  let step := towerBuildStep M e
  let T := wfRecGraph step (aleph1In M)
  have hGM : ∀ α ∈ M, ∀ r ∈ M, step α r ∈ M := fun _ _ _ _ => towerBuildStep_mem heFunc
  have hTM : T ∈ M := by
    obtain ⟨f, hfM, haf, hdom⟩ :=
      exists_wfRecApprox_mem hGM (definable3_towerBuildStep heM heFunc) aleph1In_mem
    have heq : T = restrict f (aleph1In M) := by
      ext p; dsimp only [T]; rw [mem_wfRecGraph, mem_restrict]
      constructor
      · rintro ⟨α, hα, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨haf.apply_eq hαd ▸ pair_apply_mem haf.1 hαd, α, hα, wfRec step α, rfl⟩
      · rintro ⟨hpf, α, hα, w, rfl⟩
        have hαd := haf.2.1.mem_trans hα hdom
        exact ⟨α, hα, ((apply_eq_of_mem haf.1 hpf).symm.trans (haf.apply_eq hαd)) ▸ rfl⟩
    rw [heq]; exact restrict_mem hfM aleph1In_mem
  have hTFn : IsFunction T := by
    refine ⟨fun p hp => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨α, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨α, _, rfl⟩
    · obtain ⟨α₁, _, h1⟩ := mem_wfRecGraph.mp h1
      obtain ⟨α₂, _, h2⟩ := mem_wfRecGraph.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rfl
  have hTApp : ∀ α ∈ aleph1In M, apply T α = wfRec step α := fun α hα =>
    apply_eq_of_mem hTFn (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  -- By strong transfinite induction on `α ∈ ω₁^M`, a good candidate exists at every stage `α`!
  have hGoodAll : ∀ α ∈ aleph1In M,
      wfRec step α ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
      IsInfiniteSubOmega (wfRec step α) ∧
      (∀ β ∈ α, AlmostSubset (wfRec step α) (wfRec step β) ∧
        ¬ AlmostSubset (wfRec step β) (wfRec step α)) ∧
      (IsInfiniteSubOmega (apply e α) → ¬ AlmostSubset (apply e α) (wfRec step α)) := by
    intro α hα
    have hAcc : ∀ γ : Ordinal.{u}, ∀ δ ∈ aleph1In M, δ.rank = γ →
        wfRec step δ ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
        IsInfiniteSubOmega (wfRec step δ) ∧
        (∀ β ∈ δ, AlmostSubset (wfRec step δ) (wfRec step β) ∧
          ¬ AlmostSubset (wfRec step β) (wfRec step δ)) ∧
        (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) (wfRec step δ)) := by
      intro γ
      refine WellFounded.induction
        (C := fun γ => ∀ δ ∈ aleph1In M, δ.rank = γ →
          wfRec step δ ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
          IsInfiniteSubOmega (wfRec step δ) ∧
          (∀ β ∈ δ, AlmostSubset (wfRec step δ) (wfRec step β) ∧
            ¬ AlmostSubset (wfRec step β) (wfRec step δ)) ∧
          (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) (wfRec step δ)))
        (wellFounded_lt (α := Ordinal.{u})) γ fun γ ih δ hδ1 hδr => ?_
      have hδM : δ ∈ M := hTrans aleph1In_mem hδ1
      have hδOrd : ZFSet.IsOrdinal δ := isOrdinal_aleph1In.mem hδ1
      have hPrev : ∀ β ∈ δ, wfRec step β ∈ TransitiveModel.powersetIn M ZFSet.omega ∧
          IsInfiniteSubOmega (wfRec step β) ∧
          (∀ η ∈ β, AlmostSubset (wfRec step β) (wfRec step η) ∧
            ¬ AlmostSubset (wfRec step η) (wfRec step β)) := fun β hβ => by
        have h := ih β.rank (hδr ▸ ZFSet.rank_lt_of_mem hβ) β
          (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1) rfl
        exact ⟨h.1, h.2.1, h.2.2.1⟩
      -- First find an infinite `S ∈ 𝒫^M(ω)` almost below `wfRec step β` for all `β ∈ δ`:
      have hPseudo : ∃ S ∈ TransitiveModel.powersetIn M ZFSet.omega,
          IsInfiniteSubOmega S ∧ ∀ β ∈ δ, AlmostSubset S (wfRec step β) := by
        by_cases hδ0 : δ = ∅
        · refine ⟨ZFSet.omega, (TransitiveModel.mem_powersetIn hW).mpr ⟨hW, fun _ h => h⟩,
            ⟨fun _ h => h, fun N hN => ⟨insert N N, ZFSet.omega_succ hN, ZFSet.mem_insert _ _⟩⟩,
            fun β hβ => (ZFSet.notMem_empty _ (hδ0 ▸ hβ)).elim⟩
        · -- `restrict T δ` has countable domain `δ ∈ ω₁^M`, so it CANNOT be a tower!
          let Tδ := restrict T δ
          have hTδM : Tδ ∈ M := restrict_mem hTM hδM
          have hTδFn : IsFunction Tδ := by
            refine ⟨fun p hp => hTFn.1 p (mem_restrict.mp hp).1,
              fun a b₁ b₂ h1 h2 => hTFn.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
          have hTδApp : ∀ β ∈ δ, apply Tδ β = wfRec step β := fun β hβ => by
            have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
            exact apply_eq_of_mem hTδFn (mem_restrict.mpr
              ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩)
          have hTδFunc : ZFSet.IsFunc δ (TransitiveModel.powersetIn M ZFSet.omega) Tδ := by
            refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
            · obtain ⟨hpt, β, hβ, y, rfl⟩ := mem_restrict.mp hp
              have hy : y = wfRec step β :=
                (apply_eq_of_mem hTFn hpt).symm.trans
                  (hTApp β (isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1))
              exact ZFSet.pair_mem_prod.mpr ⟨hβ, hy ▸ (hPrev β hβ).1⟩
            · have hβ1 := isOrdinal_aleph1In.isTransitive.mem_trans hβ hδ1
              refine ⟨wfRec step β, mem_restrict.mpr
                ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩,
                fun y hy => hTδFn.2 β y (wfRec step β) hy (mem_restrict.mpr
                  ⟨mem_wfRecGraph.mpr ⟨β, hβ1, rfl⟩, β, hβ, wfRec step β, rfl⟩)⟩
          have hNotTower : ¬ IsTowerIn M δ Tδ := fun ht =>
            not_isCountableIn_of_isTowerIn hδM hTδM ht (isCountableIn_of_mem_aleph1In hδ1)
          by_contra hNo
          push Not at hNo
          apply hNotTower
          refine ⟨hδOrd, hTδFunc, fun β hβ => hTδApp β hβ ▸ (hPrev β hβ).2.1,
            fun β hβ η hη hβη => by
              rw [hTδApp β hβ, hTδApp η hη]; exact (hPrev η hη).2.2 β hβη,
            fun S hSP hSinf => ?_⟩
          obtain ⟨β, hβ, hnot⟩ := hNo S hSP hSinf
          exact ⟨β, hβ, hTδApp β hβ ▸ hnot⟩
      -- Now split `S` into two disjoint infinite subsets `S₀, S₁ ∈ M`!
      obtain ⟨S, hSP, hSinf, hSbelow⟩ := hPseudo
      have hSM : S ∈ M := hTrans hPowW hSP
      obtain ⟨S₀, hS₀M, S₁, hS₁M, hS₀sub, hS₁sub, hdisj, hS₀inf, hS₁inf⟩ :=
        exists_disjoint_infinite_split hSM hSinf
      -- At least one of `S₀, S₁` fails `AlmostSubset (apply e δ) Sᵢ` (if `apply e δ` is infinite)!
      have hPick : ∃ A ∈ TransitiveModel.powersetIn M ZFSet.omega,
          IsInfiniteSubOmega A ∧ A ⊆ S ∧ ¬ AlmostSubset S A ∧
          (IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) A) := by
        have hNotS0 : ¬ AlmostSubset S S₀ := fun ⟨N, hN, hsub⟩ => by
          obtain ⟨x, hx1, hNx⟩ := hS₁inf.2 N hN
          have hx0 : x ∈ S₀ := hsub x (hS₁sub hx1) hNx
          exact ZFSet.notMem_empty x (hdisj ▸ ZFSet.mem_inter.mpr ⟨hx0, hx1⟩)
        have hNotS1 : ¬ AlmostSubset S S₁ := fun ⟨N, hN, hsub⟩ => by
          obtain ⟨x, hx0, hNx⟩ := hS₀inf.2 N hN
          have hx1 : x ∈ S₁ := hsub x (hS₀sub hx0) hNx
          exact ZFSet.notMem_empty x (hdisj ▸ ZFSet.mem_inter.mpr ⟨hx0, hx1⟩)
        have hS₀P : S₀ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hS₀M, hS₀inf.1⟩
        have hS₁P : S₁ ∈ TransitiveModel.powersetIn M ZFSet.omega :=
          (TransitiveModel.mem_powersetIn hW).mpr ⟨hS₁M, hS₁inf.1⟩
        by_cases h0 : IsInfiniteSubOmega (apply e δ) → ¬ AlmostSubset (apply e δ) S₀
        · exact ⟨S₀, hS₀P, hS₀inf, hS₀sub, hNotS0, h0⟩
        · push Not at h0
          refine ⟨S₁, hS₁P, hS₁inf, hS₁sub, hNotS1, fun _ h1 => ?_⟩
          obtain ⟨N₀, hN₀, hsub₀⟩ := h0.2
          obtain ⟨N₁, hN₁, hsub₁⟩ := h1
          obtain ⟨N, hN, hmax⟩ := omega_max hN₀ hN₁
          obtain ⟨x, hxE, hNx⟩ := h0.1.2 N hN
          have ⟨hN₀x, hN₁x⟩ := hmax x (h0.1.1 hxE) hNx
          exact ZFSet.notMem_empty x
            (hdisj ▸ ZFSet.mem_inter.mpr ⟨hsub₀ x hxE hN₀x, hsub₁ x hxE hN₁x⟩)
      obtain ⟨A, hAP, hAinf, hAsub, hNotSA, hNotEA⟩ := hPick
      obtain ⟨ξ, hξ1, hξA⟩ := heSurj A hAP
      have hexGood : ∃ ξ', towerBuildGood M e δ (wfRecGraph step δ) ξ' := by
        refine ⟨ξ, hξ1, A, hAP, hξA, hAinf, fun β hβ b _ hpair => ?_,
          fun c _ hδc hcinf => ?_⟩
        · obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hpair
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          obtain ⟨N, hN, hSN⟩ := hSbelow β hβ
          refine ⟨⟨N, hN, fun x hx hNx => hSN x (hAsub hx) hNx⟩, fun hBA => ?_⟩
          exact hNotSA (almostSubset_trans hSinf.1 ⟨N, hN, hSN⟩ hBA)
        · have hceq : c = apply e δ := (apply_eq_of_mem heFn hδc).symm
          rw [hceq] at hcinf ⊢
          exact hNotEA hcinf
      obtain ⟨ξ₀, ⟨hξ₀1, a₀, ha₀P, hξ₀a₀, ha₀inf, ha₀prev, ha₀diag⟩, hstepeq⟩ :=
        towerBuildStep_spec hexGood
      have hwf : wfRec step δ = a₀ := by
        rw [wfRec_eq]; change towerBuildStep M e δ (wfRecGraph step δ) = a₀
        rw [hstepeq, apply_eq_of_mem heFn hξ₀a₀]
      rw [hwf]
      refine ⟨ha₀P, ha₀inf, fun β hβ =>
        ha₀prev β hβ (wfRec step β) (hPrev β hβ).1 (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩),
        fun hinf => ha₀diag (apply e δ) (apply_mem_codomain heFunc hδ1)
          (pair_apply_mem heFn (heDom.symm ▸ hδ1)) hinf⟩
    exact hAcc α.rank α hα rfl
  refine ⟨T, hTM, isOrdinal_aleph1In,
    ⟨fun p hp => ?_, fun α hα => ?_⟩,
    fun α hα => hTApp α hα ▸ (hGoodAll α hα).2.1,
    fun α hα β hβ hαβ => by rw [hTApp α hα, hTApp β hβ]; exact (hGoodAll β hβ).2.2.1 α hαβ,
    fun S hSP hSinf => ?_⟩
  · obtain ⟨α, hα, rfl⟩ := mem_wfRecGraph.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hα, (hGoodAll α hα).1⟩
  · refine ⟨wfRec step α, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩,
      fun y hy => hTFn.2 α y (wfRec step α) hy (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)⟩
  · obtain ⟨α, hα1, hαS⟩ := heSurj S hSP
    have hSeq : apply e α = S := apply_eq_of_mem heFn hαS
    exact ⟨α, hα1, hTApp α hα1 ▸ (hGoodAll α hα1).2.2.2 (hSeq ▸ hSinf) |> (hSeq ▸ ·)⟩

end TopologyByExample.Forcing
