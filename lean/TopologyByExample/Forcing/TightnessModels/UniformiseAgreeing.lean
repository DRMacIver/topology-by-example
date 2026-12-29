/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Gaps
public import TopologyByExample.Forcing.BoundedQSet.QSet
public import TopologyByExample.Forcing.TightnessModels.AgreeingTower
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.TightnessModels.IncreasingEnumeration

/-!
# Separation for towers with prescribed rows gives a uniformising tower

Work in a transitive model of ZFC, and let `B₀` be a tower with arbitrarily large gaps. Suppose that
for every such tower whose rows are those of `B₀` at all indices in a closed unbounded set, and for
every almost disjoint family in its successive differences, every set of indices can be separated.
Then the complements of the rows of a tower form an increasing tower whose differences along clubs
can be uniformised.

Let `C` be a club without consecutive ordinals and let `h γ` be sets. For consecutive points `γ < δ`
of `C` the difference is the union of a part in `h γ` and a part outside `h γ`. We consider the
infinite sets among these parts, with the index `γ` for the first and `γ + 1` for the second part.
They lie in the successive differences of a tower whose first row for each `γ` is the row of `B₀`.
In the increasing enumeration of the indices, the first index for `γ` has the number `γ`, for all
`γ` in a closed unbounded set. So the first parts can be separated from the second parts.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet PartitionForcing Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- In the model `V` every set of indices can be separated, for every tower with arbitrarily large
gaps which agrees with `B₀` and every almost disjoint family in its successive differences. -/
@[expose] def SeparatesAgreeingIn (V : Set ZFSet.{u}) [TransitiveModel V] (B₀ : ZFSet.{u})
    (mode : GapDemand := .rapid) : Prop :=
  ∀ B ∈ V, ∀ A ∈ V, ∀ Y ∈ V, B ⊆ ZFSet.prod (aleph1In V) ZFSet.omega →
    A ⊆ ZFSet.prod (aleph1In V) ZFSet.omega → Y ⊆ aleph1In V →
      BoundedQSet.IsTower V (aleph1In V) B A mode → Agrees V (aleph1In V) B₀ B →
        ∃ P ∈ V, Separates (aleph1In V) A Y P

variable {mode : GapDemand}

/-- Separation for towers which agree with a given one codes all sets of indices of the almost
disjoint family of the given tower itself. -/
theorem SeparatesAgreeingIn.existsQSetIn {B A e Y : ZFSet.{u}} (h : SeparatesAgreeingIn V B mode)
    (S : Setting V B A e Y mode) : ExistsQSetIn V := by
  have h1 := aleph1In_mem (M := V)
  have hK := prod_mem h1 omega_mem
  have hc : PureDelta0.ClubAt (aleph1In V) (aleph1In V) :=
    ⟨fun _ hx ↦ hx, fun i hi ↦ ⟨_, succ_mem_aleph1 hi, ZFSet.mem_insert i i⟩, fun _ hi _ _ ↦ hi⟩
  have sub {R : ZFSet.{u}} : R ∩ ZFSet.prod (aleph1In V) ZFSet.omega ⊆
      ZFSet.prod (aleph1In V) ZFSet.omega := fun _ hx ↦ (ZFSet.mem_inter.mp hx).2
  refine S.isAlmostDisjoint.existsQSetIn_of_codes fun Z hZ hZs ↦ ?_
  obtain ⟨P, hP, hsep⟩ := h _ (inter_mem S.memB hK) _ (inter_mem S.memA hK) Z hZ sub sub hZs
    (S.tower.trim isOrdinal_aleph1In) ⟨_, h1, hc, fun i hi k hk ↦
      ZFSet.mem_inter.trans (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩))⟩
  exact ⟨P, hP, S.isAlmostDisjoint.codes fun i hi ↦ (hsep i hi).mono fun k hk hkA ↦
    hk (ZFSet.mem_inter.mpr ⟨hkA, ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_mem_omega k⟩⟩)⟩

/-- The relation `B` gives sets of natural numbers which decrease strictly modulo finite sets, have
infinite complements and have arbitrarily large gaps. -/
private structure IsGapTower (V : Set ZFSet.{u}) [TransitiveModel V] (B : ZFSet.{u})
    (mode : GapDemand) : Prop where
  mem : B ∈ V
  dec : ∀ i ∈ aleph1In V, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop,
    ZFSet.pair i (zfNat k) ∈ B → ZFSet.pair j (zfNat k) ∈ B
  strict : ∀ i ∈ aleph1In V, ∀ j ∈ i, ∃ᶠ k : ℕ in atTop,
    ZFSet.pair j (zfNat k) ∈ B ∧ ZFSet.pair i (zfNat k) ∉ B
  compl : ∀ i ∈ aleph1In V, ∃ᶠ k : ℕ in atTop, ZFSet.pair i (zfNat k) ∉ B
  gap : ∀ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ i ∈ aleph1In V, mode.gaps B i g

/-- After a shift of the indices below `ω` the rows of a tower have infinite complements. -/
private theorem exists_isGapTower {B₀ A₀ : ZFSet.{u}} (hB₀ : B₀ ∈ V)
    (hT : BoundedQSet.IsTower V (aleph1In V) B₀ A₀ mode) : ∃ B, IsGapTower V B mode ∧
      ∀ i ∈ aleph1In V, i ∉ ZFSet.omega.{u} → ∀ k : ℕ,
        ZFSet.pair i (zfNat k) ∈ B ↔ ZFSet.pair i (zfNat k) ∈ B₀ := by
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hω := omega_mem (M := V)
  obtain ⟨hdec, hsub, hdis, hinf, hgap⟩ := hT
  have hstrict {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : ∃ᶠ k : ℕ in atTop,
      ZFSet.pair j (zfNat k) ∈ B₀ ∧ ZFSet.pair i (zfNat k) ∉ B₀ := by
    have hj1 := ho.isTransitive _ hi hj
    refine Frequently.mono (Frequently.and_eventually (frequently_atTop.mpr fun a ↦ ?_)
      ((ev_iff.mp (hsub j hj1)).and (ev_iff.mp (hdis i hi j hj)))) fun k hk ↦
        ⟨hk.2.1 hk.1, hk.2.2 hk.1⟩
    obtain ⟨k, hk, hak, hkA⟩ := hinf j hj1 _ (zfNat_mem_omega a)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, zfNat_subset_iff.mp hak, hkA⟩
  let B := ZFSet.pairSep (fun i k ↦ (i ∈ ZFSet.omega.{u} ∧ ZFSet.pair (insert i i) k ∈ B₀) ∨
    (i ∉ ZFSet.omega.{u} ∧ ZFSet.pair i k ∈ B₀)) (aleph1In V) ZFSet.omega
  classical
  let s (i : ZFSet.{u}) := if i ∈ ZFSet.omega.{u} then insert i i else i
  have hBi {i} (hi : i ∈ aleph1In V) (k : ℕ) :
      ZFSet.pair i (zfNat k) ∈ B ↔ ZFSet.pair (s i) (zfNat k) ∈ B₀ := by
    have h' : ZFSet.pair i (zfNat k) ∈ B ↔ (i ∈ ZFSet.omega.{u} ∧
        ZFSet.pair (insert i i) (zfNat k) ∈ B₀) ∨
          (i ∉ ZFSet.omega.{u} ∧ ZFSet.pair i (zfNat k) ∈ B₀) := by
      constructor
      · intro h
        obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, zfNat_mem_omega k, rfl, h⟩
    rw [h']
    by_cases hω : i ∈ ZFSet.omega.{u} <;> simp [s, hω]
  have hsucc {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : insert j j ∈ insert i i := by
    rcases (ho.mem (succ_mem_aleph1 (ho.isTransitive _ hi hj))).mem_trichotomous
      (ho.mem (succ_mem_aleph1 hi)) with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert i i) |>.elim
        (fun h ↦ h ▸ hj) fun h ↦ (ZFSet.mem_asymm h hj).elim)).elim
    · rcases ZFSet.mem_insert_iff.mp (show insert i i ∈ insert j j from h) with h | h
      · exact (ZFSet.mem_asymm hj (h ▸ ZFSet.mem_insert i i)).elim
      · exact (ZFSet.mem_asymm hj ((ho.mem (ho.isTransitive _ hi hj)).isTransitive _ h
          (ZFSet.mem_insert i i))).elim
  have hs1 {i} (hi : i ∈ aleph1In V) : s i ∈ aleph1In V := by
    unfold s
    split_ifs
    exacts [succ_mem_aleph1 hi, hi]
  have hlt {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : s j ∈ s i := by
    have hio := ho.mem hi
    by_cases hiω : i ∈ ZFSet.omega.{u}
    · have hjω : j ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hiω hj
      simp only [s, hiω, hjω, ite_true]
      exact hsucc hi hj
    · by_cases hjω : j ∈ ZFSet.omega.{u}
      · simp only [s, hiω, hjω, ite_true, ite_false]
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hjω
        have hn : zfNat.{u} (n + 1) ∈ ZFSet.omega := zfNat_mem_omega _
        rcases isOrdinal_omega.mem_trichotomous hio with h | rfl | h
        exacts [hio.isTransitive _ h hn, hn, (hiω h).elim]
      · simpa only [s, hiω, hjω, ite_false] using hj
  have hne {i} (hi : i ∈ aleph1In V) : ∃ j, j ∈ s i := by
    by_cases hiω : i ∈ ZFSet.omega.{u}
    · exact ⟨i, by simp [s, hiω]⟩
    · simp only [s, hiω, ite_false]
      by_contra! h
      exact hiω ((ZFSet.eq_empty i).mpr h ▸ ZFSet.omega_zero)
  refine ⟨B, ⟨pairSep_mem (by zfdef) h1 hω, fun i hi j hj ↦ ?_, fun i hi j hj ↦ ?_,
    fun i hi ↦ ?_, fun g hg hgf ↦ ?_⟩, fun i hi hiω k ↦ ?_⟩
  · simp only [hBi hi, hBi (ho.isTransitive _ hi hj)]
    exact ev_iff.mp (hdec _ (hs1 hi) _ (hlt hi hj))
  · simp only [hBi hi, hBi (ho.isTransitive _ hi hj)]
    exact hstrict (hs1 hi) (hlt hi hj)
  · simp only [hBi hi]
    obtain ⟨j, hj⟩ := hne hi
    exact (hstrict (hs1 hi) hj).mono fun _ h ↦ h.2
  · obtain ⟨i, hi, h⟩ := hgap g hg hgf
    refine ⟨i, hi, h.mono ?_⟩
    simp only [hBi hi]
    by_cases hiω : i ∈ ZFSet.omega.{u}
    · simp only [s, hiω, ite_true]
      exact ev_iff.mp (hdec _ (succ_mem_aleph1 hi) i (ZFSet.mem_insert i i))
    · simp only [s, hiω, ite_false]
      exact .of_forall fun _ ↦ id
  · simp only [hBi hi, s, hiω, ite_false]

/-- Rows with indices in an unbounded set of countable ordinals can be separated. -/
private theorem separate_rows {B₀ : ZFSet.{u}} (hsep : SeparatesAgreeingIn V B₀ mode)
    {B : ZFSet.{u}} (hB : IsGapTower V B mode)
    {D C : ZFSet.{u}} (hD : D ∈ V) (hC : C ∈ V) (hDs : D ⊆ aleph1In V)
    (hu : ∀ α ∈ aleph1In V, ∃ β ∈ D, α ∈ β) {Q R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Definable2 V Q) (hR : Definable2 V R)
    (hQB : ∀ i ∈ D, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop, Q i (zfNat k) → ZFSet.pair j (zfNat k) ∈ B)
    (hdec : ∀ i ∈ D, ∀ j ∈ D, j ∈ i → ∀ᶠ k : ℕ in atTop, Q i (zfNat k) → Q j (zfNat k))
    (hRQ : ∀ i ∈ D, ∀ k : ℕ, R i (zfNat k) → Q i (zfNat k))
    (hdis : ∀ i ∈ D, ∀ j ∈ D, j ∈ i → ∀ᶠ k : ℕ in atTop, R j (zfNat k) → ¬Q i (zfNat k))
    (hinf : ∀ i ∈ D, ∃ᶠ k : ℕ in atTop, R i (zfNat k))
    (hag : ∀ e ∈ V, ZFSet.IsFunc (aleph1In V) D e →
      (∀ α ∈ aleph1In V, ∀ β ∈ α, apply e β ∈ apply e α) →
      (∀ z ∈ D, ∃ α ∈ aleph1In V, apply e α = z) → ∃ E ∈ V, IsClubIn V E ∧
        ∀ d ∈ E, ∀ k : ℕ, Q (apply e d) (zfNat k) ↔ ZFSet.pair d (zfNat k) ∈ B₀) :
    ∃ P ∈ V, ∀ i ∈ D, ∀ᶠ k : ℕ in atTop, R i (zfNat k) → (zfNat k ∈ P ↔ i ∈ C) := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  obtain ⟨e, he, hef, hinc, hsur⟩ := exists_increasing_enumeration hD hDs hu
  have hen := isFunction_of_isFunc hef
  have hea {j} (hj : j ∈ aleph1In V) : ZFSet.pair j (apply e j) ∈ e :=
    pair_apply_mem hen ((dom_eq_of_isFunc hef).symm ▸ hj)
  have heD {j} (hj : j ∈ aleph1In V) : apply e j ∈ D := apply_mem_codomain hef hj
  have hrow {R : ZFSet.{u} → ZFSet.{u} → Prop} {j} (hj : j ∈ aleph1In V) (k : ℕ) :
      ZFSet.pair j (zfNat k) ∈ ZFSet.pairSep (fun j k ↦ ∃ i ∈ D, ZFSet.pair j i ∈ e ∧ R i k)
        (aleph1In V) ZFSet.omega ↔ R (apply e j) (zfNat k) := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, h', i, -, hi, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
      exact (apply_eq_of_mem hen hi).symm ▸ h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hj, _, zfNat_mem_omega k, rfl, _, heD hj, hea hj, h⟩
  have hprod {R : ZFSet.{u} → ZFSet.{u} → Prop} :
      ZFSet.pairSep R (aleph1In V) ZFSet.omega ⊆ ZFSet.prod (aleph1In V) ZFSet.omega := by
    intro z hz
    obtain ⟨i, hi, k, hk, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩
  have htr {i j : ZFSet.{u}} (hi : i ∈ aleph1In V) (hj : j ∈ i) : j ∈ aleph1In V :=
    isOrdinal_aleph1In.isTransitive _ hi hj
  refine Exists.elim (hsep _ (pairSep_mem (P := fun j k ↦ ∃ i ∈ D, ZFSet.pair j i ∈ e ∧ Q i k)
    (by zfdef [hQ]) h1 hω) _ (pairSep_mem (P := fun j k ↦ ∃ i ∈ D, ZFSet.pair j i ∈ e ∧ R i k)
      (by zfdef [hR]) h1 hω) (ZFSet.sep (fun j ↦ ∃ i ∈ C, ZFSet.pair j i ∈ e) (aleph1In V))
    (sep_mem_of_definable (by zfdef) h1) hprod hprod ZFSet.sep_subset
    ⟨fun i hi j hj ↦ ev_iff.mpr ?_, fun i hi ↦ ev_iff.mpr ?_, fun i hi j hj ↦ ev_iff.mpr ?_,
      fun i hi m hm ↦ ?_, fun g hg hgf ↦ ?_⟩ ?_) ?_
  · simp only [hrow hi, hrow (htr hi hj)]
    exact hdec _ (heD hi) _ (heD (htr hi hj)) (hinc i hi j hj)
  · simp only [hrow hi]
    exact .of_forall (hRQ _ (heD hi))
  · simp only [hrow hi, hrow (htr hi hj)]
    exact hdis _ (heD hi) _ (heD (htr hi hj)) (hinc i hi j hj)
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hk, h⟩ := frequently_atTop.mp (hinf _ (heD hi)) m
    exact ⟨_, zfNat_mem_omega k, zfNat_subset_iff.mpr hk, (hrow hi k).mpr h⟩
  · obtain ⟨i, hi, h⟩ := hB.gap g hg hgf
    obtain ⟨d, hd, hid⟩ := hu i hi
    obtain ⟨j, hj, rfl⟩ := hsur d hd
    refine ⟨j, hj, h.mono ?_⟩
    simp only [hrow hj]
    exact hQB _ hd i hid
  · obtain ⟨E, hE, hEc, hEB⟩ := hag e he hef hinc hsur
    refine ⟨E, hE, hEc, fun d hd k hk ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact (hrow (hEc.1 hd) k).trans (hEB d hd k)
  · rintro P ⟨hP, hPs⟩
    refine ⟨P, hP, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, rfl⟩ := hsur i hi
    refine (hPs j hj).mono fun k hk hkR ↦ (hk ((hrow hj k).mpr hkR)).trans ?_
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, i, hi, h⟩ ↦ (apply_eq_of_mem hen h).symm ▸ hi,
      fun h ↦ ⟨hj, _, h, hea hj⟩⟩

/-- Let each member of the club `C` or its successor belong to `D`, and let `e` be the increasing
enumeration of `D`. For all `d` in a closed unbounded subset of `C` the member of `D` with the
number `d` is the first one of `d` and `d + 1` which belongs to `D`. -/
private theorem exists_club_first {C D e : ZFSet.{u}} (hC : C ∈ V) (hCc : IsClubIn V C)
    (hDs : D ⊆ aleph1In V) (hD : ∀ d ∈ C, d ∉ D → insert d d ∈ D) (he : e ∈ V)
    (hef : ZFSet.IsFunc (aleph1In V) D e)
    (hei : ∀ α ∈ aleph1In V, ∀ β ∈ α, apply e β ∈ apply e α)
    (hes : ∀ z ∈ D, ∃ α ∈ aleph1In V, apply e α = z) :
    ∃ E ∈ V, IsClubIn V E ∧ ∀ d ∈ E, d ∈ C ∧ d ∉ ZFSet.omega.{u} ∧
      ((d ∈ D ∧ apply e d = d) ∨ (d ∉ D ∧ apply e d = insert d d)) := by
  have ho := isOrdinal_aleph1In (M := V)
  have hen := isFunction_of_isFunc hef
  have heD {α} (hα : α ∈ aleph1In V) : apply e α ∈ D := apply_mem_codomain hef hα
  have hea {α} (hα : α ∈ aleph1In V) : ZFSet.pair α (apply e α) ∈ e :=
    pair_apply_mem hen ((dom_eq_of_isFunc hef).symm ▸ hα)
  obtain ⟨C₁, hC₁, hC₁c, hC₁s⟩ := exists_club_closed (M := V)
    (R := fun γ β ↦ ZFSet.pair γ β ∈ e) (by zfdef) fun γ hγ ↦
      ⟨_, hDs (heD hγ), hea hγ⟩
  obtain ⟨hC₂, hC₂c⟩ := isClubIn_above (M := V) omega_mem_aleph1In
  refine ⟨_, inter_mem hC (inter_mem hC₁ hC₂), isClubIn_inter hC (inter_mem hC₁ hC₂) hCc
    (isClubIn_inter hC₁ hC₂ hC₁c hC₂c), fun d hd ↦ ?_⟩
  obtain ⟨hdC, hd⟩ := ZFSet.mem_inter.mp hd
  obtain ⟨hd₁, hd₂⟩ := ZFSet.mem_inter.mp hd
  have hd1 := hCc.1 hdC
  have hdo := ho.mem hd1
  have hdω : d ∉ ZFSet.omega.{u} := fun h ↦ ZFSet.mem_asymm h (ZFSet.mem_sep.mp hd₂).2
  refine ⟨hdC, hdω, ?_⟩
  have hcl {α} (hα : α ∈ d) : apply e α ∈ d := by
    obtain ⟨β, hβ, -, β', hβ', h⟩ := (hC₁s d hd₁).2 α hα
    exact apply_eq_of_mem hen h ▸ hdo.isTransitive _ hβ hβ'
  have hge (α) : α ∈ aleph1In V → apply e α ∉ α := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
      exact fun hα h ↦ ih _ h (ho.isTransitive _ hα h) (hei α hα _ h)
  have hfirst {z} (hz : z ∈ D) (hzd : z ∉ d) : apply e d = z ∨ apply e d ∈ z := by
    obtain ⟨α, hα, rfl⟩ := hes z hz
    rcases hdo.mem_trichotomous (ho.mem hα) with h | rfl | h
    exacts [.inr (hei α hα d h), .inl rfl, (hzd (hcl h)).elim]
  by_cases hdD : d ∈ D
  · refine .inl ⟨hdD, ?_⟩
    exact (hfirst hdD (ZFSet.mem_irrefl d)).resolve_right (hge d hd1)
  · refine .inr ⟨hdD, ?_⟩
    refine (hfirst (hD d hdC hdD) fun h ↦
      ZFSet.mem_asymm h (ZFSet.mem_insert d d)).resolve_right fun h ↦ ?_
    rcases ZFSet.mem_insert_iff.mp h with h | h
    exacts [hdD (h ▸ heD hd1), hge d hd1 h]

/-- The complements of the rows form an increasing tower. -/
private theorem exists_complements {B : ZFSet.{u}} (hB : IsGapTower V B mode) :
    ∃ T ∈ V, IsIncOmega1TowerIn V T ∧ ∀ {i}, i ∈ aleph1In V → ∀ k : ℕ,
      zfNat k ∈ apply T i ↔ ZFSet.pair i (zfNat k) ∉ B := by
  have hBV := hB.mem
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hω := omega_mem (M := V)
  have hpow := powersetIn_mem hω
  obtain ⟨T, hTV, hTf, hTs⟩ := exists_selector_of_definable
    (P := fun i a ↦ ∀ k ∈ ZFSet.omega.{u}, k ∈ a ↔ ZFSet.pair i k ∉ B) h1 hpow (by zfdef)
    fun i hi ↦ by
      have hiV := trans h1 hi
      exact ⟨ZFSet.sep (fun k ↦ ZFSet.pair i k ∉ B) ZFSet.omega, (mem_powersetIn hω).mpr
        ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩,
        fun k hk ↦ ZFSet.mem_sep.trans (and_iff_right hk)⟩
  have hTω {i} (hi : i ∈ aleph1In V) : apply T i ⊆ ZFSet.omega :=
    ((mem_powersetIn hω).mp (apply_mem_codomain hTf hi)).2
  have hTi {i} (hi : i ∈ aleph1In V) (k : ℕ) :
      zfNat k ∈ apply T i ↔ ZFSet.pair i (zfNat k) ∉ B := hTs i hi _ (zfNat_mem_omega k)
  have hinc : IsIncOmega1TowerIn V T := by
    refine ⟨hTf, fun i hi ↦ ⟨hTω hi, fun N hN ↦ ?_⟩, fun i _ j hj hij ↦ ⟨?_, ?_⟩⟩
    · obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨k, hk, h⟩ := frequently_atTop.mp (hB.compl i hi) (N+1)
      exact ⟨_, (hTi hi k).mpr h, zfNat_mem_iff.mpr (by omega)⟩
    · have hi := ho.isTransitive _ hj hij
      obtain ⟨a, ha⟩ := eventually_atTop.mp (hB.dec j hj i hij)
      refine ⟨_, zfNat_mem_omega a, fun k hk hak ↦ ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hTω hi hk)
      exact (hTi hj k).mpr fun h ↦ (hTi hi k).mp hk (ha k (zfNat_mem_iff.mp hak).le h)
    · have hi := ho.isTransitive _ hj hij
      rintro ⟨N, hN, h⟩
      obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
      obtain ⟨k, hk, h₁, h₂⟩ := frequently_atTop.mp (hB.strict j hj i hij) (N+1)
      exact (hTi hi k).mp (h _ ((hTi hj k).mpr h₂) (zfNat_mem_iff.mpr (by omega))) h₁
  exact ⟨T, hTV, hinc, hTi⟩

/-- **Separation for towers which agree with a given one gives a uniformising tower.** -/
theorem existsUniformisingTowerIn_of_separatesAgreeing {B₀ A₀ : ZFSet.{u}}
    (hsep : SeparatesAgreeingIn V B₀ mode)
    (hB₀ : B₀ ∈ V) (hT : BoundedQSet.IsTower V (aleph1In V) B₀ A₀ mode) :
    ExistsUniformisingTowerIn V := by
  obtain ⟨B, hB, hBB₀⟩ := exists_isGapTower hB₀ hT
  have hBV := hB.mem
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hω := omega_mem (M := V)
  obtain ⟨T, hTV, hinc, hTi⟩ := exists_complements hB
  refine ⟨T, hTV, hinc, fun C hC hCc hspread h hh ↦ ?_⟩
  have hC1 {γ} (hγ : γ ∈ C) : γ ∈ aleph1In V := hCc.1 hγ
  -- The difference at a point of the club, and its two parts.
  let U (γ k : ZFSet.{u}) : Prop := ZFSet.pair γ k ∈ B ∧
    ∃ δ ∈ C, γ ∈ δ ∧ (∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) ∧ ZFSet.pair δ k ∉ B
  have hU : Definable2 V U := by unfold U; zfdef
  let In (γ k : ZFSet.{u}) : Prop := U γ k ∧ ZFSet.pair γ k ∈ h
  have hIn : Definable2 V In := by unfold In; zfdef [hU]
  let Out (γ k : ZFSet.{u}) : Prop := U γ k ∧ ZFSet.pair γ k ∉ h
  have hOut : Definable2 V Out := by unfold Out; zfdef [hU]
  let Inf (X : ZFSet.{u} → ZFSet.{u} → Prop) (γ : ZFSet.{u}) : Prop :=
    ∀ m ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ⊆ k ∧ X γ k
  have hInf {X γ} : Inf X γ ↔ ∃ᶠ k : ℕ in atTop, X γ (zfNat k) := by
    rw [frequently_atTop]
    constructor
    · intro h a
      obtain ⟨k, hk, hak, h⟩ := h _ (zfNat_mem_omega a)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨k, zfNat_subset_iff.mp hak, h⟩
    · intro h m hm
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨k, hk, h⟩ := h m
      exact ⟨_, zfNat_mem_omega k, zfNat_subset_iff.mpr hk, h⟩
  let R (i k : ZFSet.{u}) : Prop := (i ∈ C ∧ In i k) ∨ ∃ γ ∈ C, i = insert γ γ ∧ Out γ k
  have hR : Definable2 V R := by unfold R; zfdef [hIn, hOut]
  have hInfIn : Definable1 V (Inf In) := by unfold Inf; zfdef [hIn]
  let Q (i k : ZFSet.{u}) : Prop := (i ∈ C ∧ ZFSet.pair i k ∈ B) ∨
    ∃ γ ∈ C, i = insert γ γ ∧ ZFSet.pair γ k ∈ B ∧ ¬(In γ k ∧ Inf In γ)
  have hQ : Definable2 V Q := by unfold Q; zfdef [hIn, hInfIn]
  let D := ZFSet.sep (fun i ↦ (i ∈ C ∧ Inf In i) ∨ ∃ γ ∈ C, i = insert γ γ ∧ Inf Out γ)
    (aleph1In V)
  have hD : D ∈ V := sep_mem_of_definable (by unfold Inf; zfdef [hIn, hOut]) h1
  -- Successors of points of the club do not belong to the club.
  have hnotC {γ} (hγ : γ ∈ C) : insert γ γ ∉ C := fun hs ↦ by
    obtain ⟨ξ, hξ, hγξ⟩ := hspread γ hγ _ hs (ZFSet.mem_insert γ γ)
    rcases ZFSet.mem_insert_iff.mp hξ with rfl | h
    · exact ZFSet.mem_irrefl _ hγξ
    · exact ZFSet.mem_asymm hγξ h
  have hsuccinj {γ γ' : ZFSet.{u}} (h : insert γ γ = insert γ' γ') : γ = γ' := by
    rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert γ γ) with h₁ | h₁
    · exact h₁
    rcases ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert γ' γ') with h₂ | h₂
    · exact h₂.symm
    · exact (ZFSet.mem_asymm h₁ h₂).elim
  -- Consecutive points.
  have hnext {γ} (hγ : γ ∈ C) : ∃ δ ∈ C, γ ∈ δ ∧ ∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ := by
    obtain ⟨x, hx, hγx⟩ := hCc.2.1 γ (hC1 hγ)
    have hne : {x | x ∈ C ∧ γ ∈ x}.Nonempty := ⟨x, hx, hγx⟩
    have hm := WellFounded.min_mem ZFSet.mem_wf _ hne
    exact ⟨_, hm.1, hm.2, fun ξ hξ h ↦ WellFounded.not_lt_min ZFSet.mem_wf _
      (show ξ ∈ {x | x ∈ C ∧ γ ∈ x} from ⟨hξ, h⟩)⟩
  have hle {γ δ γ'} (hδ : δ ∈ C) (hγ' : γ' ∈ C) (h : γ ∈ γ')
      (hn : ∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) : δ = γ' ∨ δ ∈ γ' := by
    rcases (ho.mem (hC1 hδ)).mem_trichotomous (ho.mem (hC1 hγ')) with h' | h' | h'
    exacts [.inr h', .inl h', (hn _ hγ' h h').elim]
  have huniq {γ δ δ'} (hδ : δ ∈ C) (hδ' : δ' ∈ C) (h : γ ∈ δ) (h' : γ ∈ δ')
      (hn : ∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ) (hn' : ∀ ξ ∈ C, γ ∈ ξ → ξ ∉ δ') : δ = δ' := by
    rcases (ho.mem (hC1 hδ)).mem_trichotomous (ho.mem (hC1 hδ')) with h₁ | h₁ | h₁
    exacts [(hn' _ hδ h h₁).elim, h₁, (hn _ hδ' h' h₁).elim]
  -- A later row is almost contained in an earlier one and almost disjoint from its difference.
  have key {γ γ'} (hγ : γ ∈ C) (hγ' : γ' ∈ C) (hlt : γ ∈ γ') : ∀ᶠ k : ℕ in atTop,
      ZFSet.pair γ' (zfNat k) ∈ B → ZFSet.pair γ (zfNat k) ∈ B ∧ ¬U γ (zfNat k) := by
    obtain ⟨δ, hδ, hγδ, hn⟩ := hnext hγ
    have hδ' : ∀ᶠ k : ℕ in atTop, ZFSet.pair γ' (zfNat k) ∈ B → ZFSet.pair δ (zfNat k) ∈ B := by
      rcases hle hδ hγ' hlt hn with rfl | h
      · exact .of_forall fun _ ↦ id
      · exact hB.dec _ (hC1 hγ') _ h
    filter_upwards [hδ', hB.dec _ (hC1 hγ') _ hlt] with k h₁ h₂ hk
    refine ⟨h₂ hk, fun ⟨_, δ', hδ', hγδ', hn', h⟩ ↦ h ?_⟩
    exact huniq hδ hδ' hγδ hγδ' hn hn' ▸ h₁ hk
  -- The base point of an index.
  have hlt {γ γ' i j : ZFSet.{u}} (hγ : γ ∈ C) (hγ' : γ' ∈ C) (hi : i = γ' ∨ i = insert γ' γ')
      (hj : j = γ ∨ j = insert γ γ) (hij : j ∈ i) :
      γ ∈ γ' ∨ (γ = γ' ∧ j = γ ∧ i = insert γ γ) := by
    have hγi : γ ∈ i := by
      rcases hj with rfl | rfl
      · exact hij
      · have hio : ZFSet.IsOrdinal i := by
          rcases hi with rfl | rfl
          exacts [ho.mem (hC1 hγ'), ho.mem (succ_mem_aleph1 (hC1 hγ'))]
        exact hio.isTransitive _ hij (ZFSet.mem_insert γ γ)
    rcases hi with rfl | rfl
    · exact .inl hγi
    rcases ZFSet.mem_insert_iff.mp hγi with rfl | h
    · refine .inr ⟨rfl, ?_, rfl⟩
      rcases hj with rfl | rfl
      · rfl
      · exact (ZFSet.mem_irrefl _ hij).elim
    · exact .inl h
  have hbase {i} (hi : i ∈ D) : ∃ γ ∈ C, i = γ ∨ i = insert γ γ := by
    rcases (ZFSet.mem_sep.mp hi).2 with h | ⟨γ, hγ, h, -⟩
    exacts [⟨i, h.1, .inl rfl⟩, ⟨γ, hγ, .inr h⟩]
  -- The rows in terms of the base points.
  have hQ₁ {γ} (hγ : γ ∈ C) (k : ZFSet.{u}) : Q γ k ↔ ZFSet.pair γ k ∈ B :=
    ⟨fun h ↦ h.elim (·.2) fun ⟨γ', hγ', he, _⟩ ↦ (hnotC hγ' (he ▸ hγ)).elim, fun h ↦ .inl ⟨hγ, h⟩⟩
  have hQ₂ {γ} (hγ : γ ∈ C) (k : ZFSet.{u}) :
      Q (insert γ γ) k ↔ ZFSet.pair γ k ∈ B ∧ ¬(In γ k ∧ Inf In γ) :=
    ⟨fun h ↦ h.elim (fun h ↦ (hnotC hγ h.1).elim) fun ⟨γ', _, he, h⟩ ↦ hsuccinj he ▸ h,
      fun h ↦ .inr ⟨γ, hγ, rfl, h⟩⟩
  have hR₁ {γ} (hγ : γ ∈ C) (k : ZFSet.{u}) : R γ k ↔ In γ k :=
    ⟨fun h ↦ h.elim (·.2) fun ⟨γ', hγ', he, _⟩ ↦ (hnotC hγ' (he ▸ hγ)).elim, fun h ↦ .inl ⟨hγ, h⟩⟩
  have hR₂ {γ} (hγ : γ ∈ C) (k : ZFSet.{u}) : R (insert γ γ) k ↔ Out γ k :=
    ⟨fun h ↦ h.elim (fun h ↦ (hnotC hγ h.1).elim) fun ⟨γ', _, he, h⟩ ↦ hsuccinj he ▸ h,
      fun h ↦ .inr ⟨γ, hγ, rfl, h⟩⟩
  have hQb {γ i} (hγ : γ ∈ C) (hi : i = γ ∨ i = insert γ γ) {k} (h : Q i k) :
      ZFSet.pair γ k ∈ B := by
    rcases hi with rfl | rfl
    exacts [(hQ₁ hγ k).mp h, ((hQ₂ hγ k).mp h).1]
  have hRb {γ i} (hγ : γ ∈ C) (hi : i = γ ∨ i = insert γ γ) {k} (h : R i k) : U γ k := by
    rcases hi with rfl | rfl
    exacts [((hR₁ hγ k).mp h).1, ((hR₂ hγ k).mp h).1]
  -- One of the two parts is infinite.
  have hC2 {γ} (hγ : γ ∈ C) : Inf In γ ∨ Inf Out γ := by
    obtain ⟨δ, hδ, hγδ, hn⟩ := hnext hγ
    have hUi : ∃ᶠ k : ℕ in atTop, In γ (zfNat k) ∨ Out γ (zfNat k) :=
      (hB.strict δ (hC1 hδ) γ hγδ).mono fun k hk ↦ by
        have : U γ (zfNat k) := ⟨hk.1, δ, hδ, hγδ, hn, hk.2⟩
        by_cases hh : ZFSet.pair γ (zfNat k) ∈ h
        exacts [.inl ⟨this, hh⟩, .inr ⟨this, hh⟩]
    exact (frequently_or_distrib.mp hUi).imp hInf.mpr hInf.mpr
  have hDC {γ} (hγ : γ ∈ C) : γ ∈ D ↔ Inf In γ := by
    refine (ZFSet.mem_sep.trans (and_iff_right (hC1 hγ))).trans ⟨fun h ↦ ?_, fun h ↦ .inl ⟨hγ, h⟩⟩
    rcases h with h | ⟨γ', hγ', he, -⟩
    exacts [h.2, (hnotC hγ' (he ▸ hγ)).elim]
  refine Exists.elim (separate_rows hsep hB hD hC ZFSet.sep_subset (fun α hα ↦ ?_) hQ hR
    (fun i hi j hj ↦ ?_) (fun i hi j hj hji ↦ ?_) (fun i hi k hk ↦ ?_) (fun i hi j hj hji ↦ ?_)
    (fun i hi ↦ ?_) fun e he hef hei hes ↦ ?_) ?_
  · -- The set of indices is unbounded.
    obtain ⟨γ, hγ, hαγ⟩ := hCc.2.1 α hα
    rcases hC2 hγ with hi | hi
    · exact ⟨γ, ZFSet.mem_sep.mpr ⟨hC1 hγ, .inl ⟨hγ, hi⟩⟩, hαγ⟩
    · exact ⟨_, ZFSet.mem_sep.mpr ⟨succ_mem_aleph1 (hC1 hγ), .inr ⟨γ, hγ, rfl, hi⟩⟩,
        ZFSet.mem_insert_of_mem _ hαγ⟩
  · obtain ⟨γ, hγ, hiγ⟩ := hbase hi
    have hj' : j = γ ∨ j ∈ γ := by
      rcases hiγ with rfl | rfl
      exacts [.inr hj, ZFSet.mem_insert_iff.mp hj]
    rcases hj' with rfl | hj'
    · exact .of_forall fun k h ↦ hQb hγ hiγ h
    · exact (hB.dec γ (hC1 hγ) j hj').mono fun k hk h ↦ hk (hQb hγ hiγ h)
  · obtain ⟨γ', hγ', hi'⟩ := hbase hi
    obtain ⟨γ, hγ, hj'⟩ := hbase hj
    rcases hlt hγ hγ' hi' hj' hji with h | ⟨rfl, rfl, rfl⟩
    · filter_upwards [key hγ hγ' h] with k hk hkQ
      obtain ⟨h₁, h₂⟩ := hk (hQb hγ' hi' hkQ)
      rcases hj' with rfl | rfl
      exacts [(hQ₁ hγ _).mpr h₁, (hQ₂ hγ _).mpr ⟨h₁, fun h ↦ h₂ h.1.1⟩]
    · exact .of_forall fun k hk ↦ (hQ₁ hγ _).mpr ((hQ₂ hγ _).mp hk).1
  · obtain ⟨γ, hγ, hi'⟩ := hbase hi
    have hU₁ := hRb hγ hi' hk
    rcases hi' with rfl | rfl
    · exact (hQ₁ hγ _).mpr hU₁.1
    · exact (hQ₂ hγ _).mpr ⟨hU₁.1, fun h ↦ ((hR₂ hγ _).mp hk).2 h.1.2⟩
  · obtain ⟨γ', hγ', hi'⟩ := hbase hi
    obtain ⟨γ, hγ, hj'⟩ := hbase hj
    rcases hlt hγ hγ' hi' hj' hji with h | ⟨rfl, rfl, rfl⟩
    · exact (key hγ hγ' h).mono fun k hk hkR hkQ ↦ (hk (hQb hγ' hi' hkQ)).2 (hRb hγ hj' hkR)
    · have h : Inf In j := (hDC hγ).mp hj
      exact .of_forall fun k hkR hkQ ↦ ((hQ₂ hγ _).mp hkQ).2 ⟨(hR₁ hγ _).mp hkR, h⟩
  · rcases (ZFSet.mem_sep.mp hi).2 with ⟨hγ, h⟩ | ⟨γ, hγ, rfl, h⟩
    · exact (hInf.mp h).mono fun k ↦ (hR₁ hγ _).mpr
    · exact (hInf.mp h).mono fun k ↦ (hR₂ hγ _).mpr
  · -- The enumeration has the same rows at all indices in a closed unbounded set.
    obtain ⟨E, hE, hEc, hEs⟩ := exists_club_first hC hCc ZFSet.sep_subset (fun d hd hdD ↦
      ZFSet.mem_sep.mpr ⟨succ_mem_aleph1 (hC1 hd), .inr ⟨d, hd, rfl,
        (hC2 hd).resolve_left (mt (hDC hd).mpr hdD)⟩⟩) he hef hei hes
    refine ⟨E, hE, hEc, fun d hd k ↦ ?_⟩
    obtain ⟨hdC, hdω, h⟩ := hEs d hd
    refine Iff.trans ?_ (hBB₀ d (hC1 hdC) hdω k)
    rcases h with ⟨-, h⟩ | ⟨hdD, h⟩ <;> rw [h]
    · exact hQ₁ hdC _
    · exact (hQ₂ hdC _).trans (and_iff_left fun h ↦ hdD ((hDC hdC).mpr h.2))
  · -- The separating set uniformises.
    rintro W ⟨hW, hWs⟩
    refine ⟨W, hW, fun γ hγ δ hδ hγδ hn ↦ ev_iff.mpr ?_⟩
    have hU' {k : ℕ} (h₁ : zfNat k ∈ apply T δ) (h₂ : zfNat k ∉ apply T γ) : U γ (zfNat k) :=
      ⟨not_not.mp fun h ↦ h₂ ((hTi (hC1 hγ) k).mpr h), δ, hδ, hγδ, hn, (hTi (hC1 hδ) k).mp h₁⟩
    have h₁ : ∀ᶠ k : ℕ in atTop, In γ (zfNat k) → zfNat k ∈ W := by
      by_cases hi : Inf In γ
      · exact (hWs γ (ZFSet.mem_sep.mpr ⟨hC1 hγ, .inl ⟨hγ, hi⟩⟩)).mono fun k hk h ↦
          (hk ((hR₁ hγ _).mpr h)).mpr hγ
      · exact (not_frequently.mp (mt hInf.mpr hi)).mono fun k hk h ↦ (hk h).elim
    have h₂ : ∀ᶠ k : ℕ in atTop, Out γ (zfNat k) → zfNat k ∉ W := by
      by_cases hi : Inf Out γ
      · exact (hWs _ (ZFSet.mem_sep.mpr ⟨succ_mem_aleph1 (hC1 hγ), .inr ⟨γ, hγ, rfl, hi⟩⟩)).mono
          fun k hk h ↦ mt (hk ((hR₂ hγ _).mpr h)).mp (hnotC hγ)
      · exact (not_frequently.mp (mt hInf.mpr hi)).mono fun k hk h ↦ (hk h).elim
    filter_upwards [h₁, h₂] with k h₁ h₂ hkδ hkγ
    have hk := hU' hkδ hkγ
    exact ⟨fun hW ↦ not_not.mp fun hh ↦ h₂ ⟨hk, hh⟩ hW, fun hh ↦ h₁ ⟨hk, hh⟩⟩

end TopologyByExample.Forcing.TowerCoding
