/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BoundedQSet.Separate
public import TopologyByExample.Forcing.TightnessModels.UniformisingTowerIn
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.TightnessModels.IncreasingEnumeration

/-!
# Separation for towers gives a uniformising tower

Work in a transitive model of ZFC. Suppose that there is a tower with arbitrarily large gaps, and
that for every such tower, with an almost disjoint family in its successive differences, every set
of indices can be separated. Then the complements of the rows of a tower form an increasing tower
whose differences along clubs can be uniformised.

Let `C` be a club without consecutive ordinals and let `h γ` be sets. For consecutive points `γ < δ`
of `C` the difference is the union of a part in `h γ` and a part outside `h γ`. We consider the
infinite sets among these parts, with the index `γ` for the first and `γ + 1` for the second part.
They lie in the successive differences of a tower, so the first parts can be separated from the
second parts.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.TowerCoding

open TransitiveModel BoundedQSet PartitionForcing Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- In the model `V` every set of indices can be separated, for every tower with arbitrarily large
gaps and every almost disjoint family in its successive differences. -/
@[expose] def SeparatesTowersIn (V : Set ZFSet.{u}) [TransitiveModel V] : Prop :=
  ∀ B ∈ V, ∀ A ∈ V, ∀ Y ∈ V, B ⊆ ZFSet.prod (aleph1In V) ZFSet.omega →
    A ⊆ ZFSet.prod (aleph1In V) ZFSet.omega → Y ⊆ aleph1In V →
      BoundedQSet.IsTower V (aleph1In V) B A → ∃ P ∈ V, Separates (aleph1In V) A Y P

/-- The relation `B` gives sets of natural numbers which decrease strictly modulo finite sets, have
infinite complements and have arbitrarily large gaps. -/
private structure IsGapTower (V : Set ZFSet.{u}) [TransitiveModel V] (B : ZFSet.{u}) : Prop where
  mem : B ∈ V
  dec : ∀ i ∈ aleph1In V, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop,
    ZFSet.pair i (zfNat k) ∈ B → ZFSet.pair j (zfNat k) ∈ B
  strict : ∀ i ∈ aleph1In V, ∀ j ∈ i, ∃ᶠ k : ℕ in atTop,
    ZFSet.pair j (zfNat k) ∈ B ∧ ZFSet.pair i (zfNat k) ∉ B
  compl : ∀ i ∈ aleph1In V, ∃ᶠ k : ℕ in atTop, ZFSet.pair i (zfNat k) ∉ B
  gap : ∀ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g → ∃ i ∈ aleph1In V, ∀ᶠ x : ℕ in atTop,
    ZFSet.pair i (zfNat x) ∈ B → ∀ y : ℕ, ZFSet.pair i (zfNat y) ∈ B → x < y →
      ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair (zfNat x) z ∈ g → z ∈ zfNat y

private theorem succ_mem {i : ZFSet.{u}} (hi : i ∈ aleph1In V) : insert i i ∈ aleph1In V :=
  isLimitOrdinal_aleph1In.2.2 i hi

/-- The rows of a tower with successor indices have infinite complements. -/
private theorem exists_isGapTower {B₀ A₀ : ZFSet.{u}} (hB₀ : B₀ ∈ V)
    (hT : BoundedQSet.IsTower V (aleph1In V) B₀ A₀) : ∃ B, IsGapTower V B := by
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
  let B := ZFSet.pairSep (fun i k ↦ ZFSet.pair (insert i i) k ∈ B₀) (aleph1In V) ZFSet.omega
  have hBi {i} (hi : i ∈ aleph1In V) (k : ℕ) :
      ZFSet.pair i (zfNat k) ∈ B ↔ ZFSet.pair (insert i i) (zfNat k) ∈ B₀ := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_pairSep.mpr ⟨_, hi, _, zfNat_mem_omega k, rfl, h⟩
  have hsucc {i j} (hi : i ∈ aleph1In V) (hj : j ∈ i) : insert j j ∈ insert i i := by
    rcases (ho.mem (succ_mem (ho.isTransitive _ hi hj))).mem_trichotomous
      (ho.mem (succ_mem hi)) with h | h | h
    · exact h
    · exact (ZFSet.mem_irrefl _ (ZFSet.mem_insert_iff.mp (h ▸ ZFSet.mem_insert i i) |>.elim
        (fun h ↦ h ▸ hj) fun h ↦ (ZFSet.mem_asymm h hj).elim)).elim
    · rcases ZFSet.mem_insert_iff.mp (show insert i i ∈ insert j j from h) with h | h
      · exact (ZFSet.mem_asymm hj (h ▸ ZFSet.mem_insert i i)).elim
      · exact (ZFSet.mem_asymm hj ((ho.mem (ho.isTransitive _ hi hj)).isTransitive _ h
          (ZFSet.mem_insert i i))).elim
  refine ⟨B, pairSep_mem (by zfdef) h1 hω, fun i hi j hj ↦ ?_, fun i hi j hj ↦ ?_, fun i hi ↦ ?_,
    fun g hg hgf ↦ ?_⟩
  · simp only [hBi hi, hBi (ho.isTransitive _ hi hj)]
    exact ev_iff.mp (hdec _ (succ_mem hi) _ (hsucc hi hj))
  · simp only [hBi hi, hBi (ho.isTransitive _ hi hj)]
    exact hstrict (succ_mem hi) (hsucc hi hj)
  · simp only [hBi hi]
    exact (hstrict (succ_mem hi) (ZFSet.mem_insert i i)).mono fun _ h ↦ h.2
  · obtain ⟨i, hi, h⟩ := hgap g hg hgf
    refine ⟨i, hi, ?_⟩
    simp only [hBi hi]
    obtain ⟨a, ha⟩ := eventually_atTop.mp
      (ev_iff.mp (hdec _ (succ_mem hi) i (ZFSet.mem_insert i i)))
    filter_upwards [ev_iff.mp h, eventually_ge_atTop a] with x hx hax hxB y hyB hxy
    exact hx (ha x hax hxB) _ (zfNat_mem_omega y) (ha y (by omega) hyB) (zfNat_mem_iff.mpr hxy)

/-- Rows with indices in an unbounded set of countable ordinals can be separated. -/
private theorem separate_rows (hsep : SeparatesTowersIn V) {B : ZFSet.{u}} (hB : IsGapTower V B)
    {D C : ZFSet.{u}} (hD : D ∈ V) (hC : C ∈ V) (hDs : D ⊆ aleph1In V)
    (hu : ∀ α ∈ aleph1In V, ∃ β ∈ D, α ∈ β) {Q R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Definable2 V Q) (hR : Definable2 V R)
    (hQB : ∀ i ∈ D, ∀ j ∈ i, ∀ᶠ k : ℕ in atTop, Q i (zfNat k) → ZFSet.pair j (zfNat k) ∈ B)
    (hdec : ∀ i ∈ D, ∀ j ∈ D, j ∈ i → ∀ᶠ k : ℕ in atTop, Q i (zfNat k) → Q j (zfNat k))
    (hRQ : ∀ i ∈ D, ∀ k : ℕ, R i (zfNat k) → Q i (zfNat k))
    (hdis : ∀ i ∈ D, ∀ j ∈ D, j ∈ i → ∀ᶠ k : ℕ in atTop, R j (zfNat k) → ¬Q i (zfNat k))
    (hinf : ∀ i ∈ D, ∃ᶠ k : ℕ in atTop, R i (zfNat k)) :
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
      fun i hi m hm ↦ ?_, fun g hg hgf ↦ ?_⟩) ?_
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
    refine ⟨j, hj, ev_iff.mpr ?_⟩
    obtain ⟨a, ha⟩ := eventually_atTop.mp (hQB _ hd i hid)
    simp only [hrow hj]
    filter_upwards [h, eventually_ge_atTop a] with x hx hax hxQ y hy hyQ hxy
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
    have hxy := zfNat_mem_iff.mp hxy
    exact hx (ha x hax hxQ) y (ha y (by omega) ((hrow hj y).mp hyQ)) hxy
  · rintro P ⟨hP, hPs⟩
    refine ⟨P, hP, fun i hi ↦ ?_⟩
    obtain ⟨j, hj, rfl⟩ := hsur i hi
    refine (hPs j hj).mono fun k hk hkR ↦ (hk ((hrow hj k).mpr hkR)).trans ?_
    refine ZFSet.mem_sep.trans ⟨fun ⟨_, i, hi, h⟩ ↦ (apply_eq_of_mem hen h).symm ▸ hi,
      fun h ↦ ⟨hj, _, h, hea hj⟩⟩

/-- **Separation for towers gives a uniformising tower.** -/
theorem existsUniformisingTowerIn_of_separates (hsep : SeparatesTowersIn V) {B₀ A₀ : ZFSet.{u}}
    (hB₀ : B₀ ∈ V) (hT : BoundedQSet.IsTower V (aleph1In V) B₀ A₀) :
    ExistsUniformisingTowerIn V := by
  obtain ⟨B, hB⟩ := exists_isGapTower hB₀ hT
  have hBV := hB.mem
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hω := omega_mem (M := V)
  have hpow := powersetIn_mem hω
  -- The complements of the rows.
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
  let Q (i k : ZFSet.{u}) : Prop := (i ∈ C ∧ ZFSet.pair i k ∈ B) ∨
    ∃ γ ∈ C, i = insert γ γ ∧ ZFSet.pair γ k ∈ B ∧ ¬In γ k
  have hQ : Definable2 V Q := by unfold Q; zfdef [hIn]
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
          exacts [ho.mem (hC1 hγ'), ho.mem (succ_mem (hC1 hγ'))]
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
      Q (insert γ γ) k ↔ ZFSet.pair γ k ∈ B ∧ ¬In γ k :=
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
  refine Exists.elim (separate_rows hsep hB hD hC ZFSet.sep_subset (fun α hα ↦ ?_) hQ hR
    (fun i hi j hj ↦ ?_) (fun i hi j hj hji ↦ ?_) (fun i hi k hk ↦ ?_) (fun i hi j hj hji ↦ ?_)
    (fun i hi ↦ ?_)) ?_
  · -- The set of indices is unbounded.
    obtain ⟨γ, hγ, hαγ⟩ := hCc.2.1 α hα
    obtain ⟨δ, hδ, hγδ, hn⟩ := hnext hγ
    have hUi : ∃ᶠ k : ℕ in atTop, In γ (zfNat k) ∨ Out γ (zfNat k) :=
      (hB.strict δ (hC1 hδ) γ hγδ).mono fun k hk ↦ by
        have : U γ (zfNat k) := ⟨hk.1, δ, hδ, hγδ, hn, hk.2⟩
        by_cases hh : ZFSet.pair γ (zfNat k) ∈ h
        exacts [.inl ⟨this, hh⟩, .inr ⟨this, hh⟩]
    rcases frequently_or_distrib.mp hUi with hi | hi
    · exact ⟨γ, ZFSet.mem_sep.mpr ⟨hC1 hγ, .inl ⟨hγ, hInf.mpr hi⟩⟩, hαγ⟩
    · exact ⟨_, ZFSet.mem_sep.mpr ⟨succ_mem (hC1 hγ), .inr ⟨γ, hγ, rfl, hInf.mpr hi⟩⟩,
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
      exacts [(hQ₁ hγ _).mpr h₁, (hQ₂ hγ _).mpr ⟨h₁, fun h ↦ h₂ h.1⟩]
    · exact .of_forall fun k hk ↦ (hQ₁ hγ _).mpr ((hQ₂ hγ _).mp hk).1
  · obtain ⟨γ, hγ, hi'⟩ := hbase hi
    have hU₁ := hRb hγ hi' hk
    rcases hi' with rfl | rfl
    · exact (hQ₁ hγ _).mpr hU₁.1
    · exact (hQ₂ hγ _).mpr ⟨hU₁.1, fun h ↦ ((hR₂ hγ _).mp hk).2 h.2⟩
  · obtain ⟨γ', hγ', hi'⟩ := hbase hi
    obtain ⟨γ, hγ, hj'⟩ := hbase hj
    rcases hlt hγ hγ' hi' hj' hji with h | ⟨rfl, rfl, rfl⟩
    · exact (key hγ hγ' h).mono fun k hk hkR hkQ ↦ (hk (hQb hγ' hi' hkQ)).2 (hRb hγ hj' hkR)
    · exact .of_forall fun k hkR hkQ ↦ ((hQ₂ hγ _).mp hkQ).2 ((hR₁ hγ _).mp hkR)
  · rcases (ZFSet.mem_sep.mp hi).2 with ⟨hγ, h⟩ | ⟨γ, hγ, rfl, h⟩
    · exact (hInf.mp h).mono fun k ↦ (hR₁ hγ _).mpr
    · exact (hInf.mp h).mono fun k ↦ (hR₂ hγ _).mpr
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
      · exact (hWs _ (ZFSet.mem_sep.mpr ⟨succ_mem (hC1 hγ), .inr ⟨γ, hγ, rfl, hi⟩⟩)).mono
          fun k hk h ↦ mt (hk ((hR₂ hγ _).mpr h)).mp (hnotC hγ)
      · exact (not_frequently.mp (mt hInf.mpr hi)).mono fun k hk h ↦ (hk h).elim
    filter_upwards [h₁, h₂] with k h₁ h₂ hkδ hkγ
    have hk := hU' hkδ hkγ
    exact ⟨fun hW ↦ not_not.mp fun hh ↦ h₂ ⟨hk, hh⟩ hW, fun hh ↦ h₁ ⟨hk, hh⟩⟩

end TopologyByExample.Forcing.TowerCoding
