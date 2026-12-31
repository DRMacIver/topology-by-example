/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Mix
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.FunctionValues
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.Submodels.CountableModel
import Mathlib.Order.Filter.Finite
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Thinning conditions

Suppose that every big set of labels at a node `t` of a condition contains a set with a property
`𝓗 t` which is big with an exponent smaller by one. Then the labels of the condition can be thinned
out so that all sets of labels have this property. The difficulty is that the thinner sets of labels
must still contain right labels for all functions of the family; for this we prescribe the labels
for more and more functions before thinning, and use the mixing of assignments.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- There are countable ordinals closed under a given function on the finite subsets of `ω₁`. -/
theorem exists_height {V : Set ZFSet.{u}} [TransitiveModel V] {A Ξ α₀ : ZFSet.{u}} (hA : A ∈ V)
    (hΞ : Ξ ∈ V) (hα : α₀ ∈ aleph1In V)
    (h : ∀ a ∈ A, ∃ ξ ∈ aleph1In V, ZFSet.pair a ξ ∈ Ξ) :
    ∃ δ ∈ aleph1In V, α₀ ∈ δ ∧ ∀ a ∈ A, {z | z ∈ a}.Finite → a ⊆ δ →
      ∃ ξ ∈ δ, ZFSet.pair a ξ ∈ Ξ := by
  obtain ⟨θ, N, hN, hx⟩ := PartitionForcing.exists_model (V := V) (xs := [A, Ξ, α₀]) (by
    simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq]
    exact ⟨hA, hΞ, trans aleph1In_mem hα⟩)
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hx
  obtain ⟨-, hΞN, hαN⟩ := hx
  refine ⟨_, hN.height_mem, ZFSet.mem_inter.mpr ⟨hαN, hα⟩, fun a ha haf haδ ↦ ?_⟩
  have haN := hN.finite_mem hαN haf fun z hz ↦ (ZFSet.mem_inter.mp (haδ hz)).1
  obtain ⟨ξ, hξ, hξa⟩ := h a ha
  obtain ⟨ξ, hξ, hξa⟩ := hN.pick (hN.section_mem (hN.aleph1 hαN) hΞN haN)
    ⟨ξ, ZFSet.mem_sep.mpr ⟨hξ, hξa⟩⟩
  obtain ⟨hξ1, hξa⟩ := ZFSet.mem_sep.mp hξa
  exact ⟨ξ, ZFSet.mem_inter.mpr ⟨hξ, hξ1⟩, hξa⟩

/-- Sets of numbers are determined by the natural numbers in them. -/
theorem eq_of_nums {O O' : ZFSet.{u}} (h : O ⊆ ZFSet.omega) (h' : O' ⊆ ZFSet.omega)
    (he : nums O = nums O') : O = O' := ZFSet.ext fun x ↦ by
  refine ⟨fun hx ↦ ?_, fun hx ↦ ?_⟩
  · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (h hx)
    exact (Set.ext_iff.mp he d).mp hx
  · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (h' hx)
    exact (Set.ext_iff.mp he d).mpr hx

/-- Nonempty countable ordinals are enumerated in the model. -/
theorem exists_enumeration {V : Set ZFSet.{u}} [TransitiveModel V] {δ α₀ : ZFSet.{u}}
    (hδ : δ ∈ aleph1In V) (hα : α₀ ∈ δ) : ∃ e ∈ V, ZFSet.IsFunc ZFSet.omega δ e ∧
      (∀ i : ℕ, ZFSet.pair (zfNat i) (apply e (zfNat i)) ∈ e) ∧
      (∀ {i α}, ZFSet.pair i α ∈ e → α = apply e i) ∧
      ∀ α ∈ δ, ∃ i : ℕ, apply e (zfNat i) = α := by
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn (trans aleph1In_mem hδ) omega_mem hα
    (isCountableIn_of_mem_aleph1In hδ)
  have heq {i α : ZFSet.{u}} (h : ZFSet.pair i α ∈ e) : α = apply e i :=
    (apply_eq_of_mem (isFunction_of_isFunc hef) h).symm
  refine ⟨e, he, hef, fun i ↦ pair_apply_mem (isFunction_of_isFunc hef)
    ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega i), heq, fun α hα ↦ ?_⟩
  obtain ⟨i, hi, hiα⟩ := hes α hα
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact ⟨i, (heq hiα).symm⟩

namespace Params

variable {V : Set ZFSet.{u}} [TransitiveModel V] {D : Params M} {T Y p a b t : ZFSet.{u}} {l n₀ : ℕ}

/-- The labels in the set which are right for the functions with index in `b`. -/
def rightOn (D : Params M) (Y b : ZFSet.{u}) (j : ℕ) (O : Set ℕ) : Set ℕ :=
  {d | d ∈ O ∧ ∀ α ∈ b, D.Right Y α j d}

/-- The set of labels contains a big set at the place `j`, with the exponent `n`. -/
def HasBig (D : Params M) (j n : ℕ) (O : Set ℕ) : Prop := ∃ O' ⊆ O, D.BigAt j n O'

/-- Big sets of labels contain big sets. -/
theorem BigAt.hasBig {j n : ℕ} {O : Set ℕ} (h : D.BigAt j n O) : D.HasBig j n O :=
  ⟨O, subset_rfl, h⟩

/-- Prescribe a compatible sign for each point of a short list of functions.
If indices have the same value, their signs must also agree. -/
theorem BigAt.hasBig_rightOn {B : Finset ZFSet.{u}} {j m : ℕ} {O : Set ℕ}
    (hbig : D.BigAt j (m + 2) O) (hb : b ⊆ aleph1In M)
    (hBb : ∀ {α : ZFSet.{u}}, α ∈ B ↔ α ∈ b) (hc : 2 * B.card ≤ j)
    (hr : ∀ α ∈ b, ∃ d ∈ O, D.Right Y α j d)
    (he : ∀ α ∈ b, ∀ α' ∈ b, D.pt α j = D.pt α' j → (α ∈ Y ↔ α' ∈ Y)) :
    D.HasBig j m (D.rightOn Y b j O) := by
  classical
  let S := B.image fun α ↦ D.pt α j
  have hlt {d : ℕ} (hd : d ∈ O) := D.sys.lt hbig _ hd
  have hSr : S ⊆ Finset.range (Num.P j) := fun q hq ↦ by
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hq
    exact Finset.mem_range.mpr (pt_lt (hb (hBb.mp hα)) _)
  let σ (q : ℕ) : Prop := ∃ α ∈ B, D.pt α j = q ∧ α ∈ Y
  have hσ {α} (hα : α ∈ B) : σ (D.pt α j) ↔ α ∈ Y :=
    ⟨fun ⟨α', hα', hval, hY⟩ ↦ (he _ (hBb.mp hα') _ (hBb.mp hα) hval).mp hY,
      fun h ↦ ⟨α, hα, rfl, h⟩⟩
  have hc : 2 * S.card ≤ j := by
    have : S.card ≤ B.card := Finset.card_image_le
    omega
  obtain ⟨O, hO, hOb⟩ := D.sys.prescribe hbig S hSr hc σ fun d hd q hq ↦ by
    obtain ⟨hq, hqf⟩ := Finset.mem_inter.mp hq
    obtain ⟨α, hα, rfl⟩ := Finset.mem_image.mp hq
    obtain ⟨d', hd'', hr⟩ := hr α (hBb.mp hα)
    rw [right_iff (hb (hBb.mp hα)) (hlt hd'')] at hr
    rw [(mem_fixed.mp hqf).2 d hd d' hd'', hr, hσ hα]
  refine ⟨O, fun d hd ↦ ⟨(hO hd).1, fun α hα ↦ ?_⟩, hOb⟩
  have hα' := hBb.mpr hα
  exact (right_iff (hb hα) (hlt (hO hd).1)).mpr
    (((hO hd).2 _ (Finset.mem_image_of_mem _ hα')).trans (hσ hα'))

/-- Prescribing the behaviour for finitely many functions leaves big sets of labels. -/
theorem IsCond.big_right (hp : D.IsCond T Y p) (hb : b ⊆ aleph1In M) (hf : {z | z ∈ b}.Finite)
    (m : ℕ) : ∃ k, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
      D.HasBig (lh t) m (D.rightOn Y b (lh t) (nums (lab p t))) := by
  classical
  obtain ⟨B, hB⟩ := hf.exists_finset_coe
  have hBb {α : ZFSet.{u}} : α ∈ B ↔ α ∈ b := by rw [← Finset.mem_coe, hB]; rfl
  obtain ⟨k₁, hk₁⟩ := hp.big (m + 2)
  have hr : ∃ k, ∀ α ∈ B, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
      ∃ d : ℕ, snoc t (zfNat d) ∈ p ∧ D.Right Y α (lh t) d := by
    choose! k hk using hp.right
    exact ⟨B.sup k, fun α hα t ht h ↦ hk α (hb (hBb.mp hα)) t ht ((Finset.le_sup hα).trans h)⟩
  obtain ⟨k₂, hk₂⟩ := hr
  have hd : ∃ k, ∀ α ∈ B, ∀ α' ∈ B, ∀ j ≥ k, D.pt α j = D.pt α' j → α = α' := by
    have key (α) (hα : α ∈ B) (α') (hα' : α' ∈ B) :
        ∀ᶠ j in Filter.atTop, D.pt α j = D.pt α' j → α = α' := by
      have h1 := hb (hBb.mp hα)
      have h2 := hb (hBb.mp hα')
      have hlt {α α'} (h1 : α ∈ aleph1In M) (h2 : α' ∈ aleph1In M) (h : α' ∈ α) :
          ∀ᶠ j in Filter.atTop, D.pt α j ≠ D.pt α' j := by
        refine (D.family.diff α h1 α' h).mono fun j hj he ↦ ?_
        exact hj _ ((pair_mem_x h1).mpr rfl) ((pair_mem_x h2).mpr (he ▸ rfl))
      rcases (isOrdinal_aleph1In.mem h1).mem_trichotomous (isOrdinal_aleph1In.mem h2) with h | h | h
      · exact (hlt h2 h1 h).mono fun j hj he ↦ (hj he.symm).elim
      · exact .of_forall fun _ _ ↦ h
      · exact (hlt h1 h2 h).mono fun j hj he ↦ (hj he).elim
    have := (Filter.eventually_all_finset B (l := Filter.atTop)
      (p := fun α j ↦ ∀ α' ∈ B, D.pt α j = D.pt α' j → α = α')).mpr
      fun α hα ↦ (Filter.eventually_all_finset B (l := Filter.atTop)
        (p := fun α' j ↦ D.pt α j = D.pt α' j → α = α')).mpr (key α hα)
    obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp this
    exact ⟨k, fun α hα α' hα' j hj ↦ hk j hj α hα α' hα'⟩
  obtain ⟨k₃, hk₃⟩ := hd
  refine ⟨max (max k₁ k₂) (max k₃ (2 * B.card)), fun t ht hl hT ↦ ?_⟩
  have hbig := hk₁ t ht (by omega) hT
  refine hbig.hasBig_rightOn hb (B := B) hBb (by omega) (fun α hα ↦ ?_) ?_
  · obtain ⟨d, hd, hr⟩ := hk₂ α (hBb.mpr hα) t ht (by omega) hT
    exact ⟨d, mem_nums_lab.mpr hd, hr⟩
  · intro α hα α' hα' he
    rw [hk₃ α (hBb.mpr hα) α' (hBb.mpr hα') (lh t) (by omega) he]

/-- One thinner set of labels serves for all exponents. -/
private theorem exists_uniform {𝓗 : ZFSet.{u} → Prop} {O : ZFSet.{u}} {j : ℕ} {τ : Prop}
    (h0 : τ → D.BigAt j (n₀ + 1) (nums O))
    (h1 : ¬τ → ∃ O' ⊆ O, (∃ x, x ∈ O') ∧ 𝓗 O')
    (h2 : τ → ∀ m ≥ n₀, D.BigAt j (m + 1) (nums O) → ∃ O' ⊆ O, D.BigAt j m (nums O') ∧ 𝓗 O') :
    ∃ O' ⊆ O, (∃ x, x ∈ O') ∧ 𝓗 O' ∧
      (τ → ∀ m ≥ n₀, D.BigAt j (m + 1) (nums O) → D.BigAt j m (nums O')) := by
  classical
  by_cases hτ : τ
  · have hm := le_refl n₀
    have hb := h0 hτ
    obtain ⟨B, hB⟩ := D.sys.bounded j
    let Q (m : ℕ) : Prop := n₀ ≤ m ∧ D.BigAt j (m + 1) (nums O)
    have hle {m : ℕ} (hb : D.BigAt j (m + 1) (nums O)) : m ≤ B := by
      have := hB _ _ hb
      omega
    obtain ⟨hm', hb'⟩ := Nat.findGreatest_spec (P := Q) (hle hb) ⟨hm, hb⟩
    obtain ⟨O', hO, hO', hH⟩ := h2 hτ _ hm' hb'
    obtain ⟨d, hd⟩ := hO'.nonempty
    exact ⟨O', hO, ⟨_, hd⟩, hH, fun _ k hk hb ↦
      hO'.mono (Nat.le_findGreatest (P := Q) (hle hb) ⟨hk, hb⟩)⟩
  · obtain ⟨O', hO, hne, hH⟩ := h1 hτ
    exact ⟨O', hO, hne, hH, fun h ↦ (hτ h).elim⟩

/-- The thinner set `O` of labels at the node `t` for the set `b` of indices. -/
structure ThinAt (D : Params M) (𝓗 : ZFSet.{u} → ZFSet.{u} → Prop) (T Y p a : ZFSet.{u})
    (n₀ : ℕ) (b t O : ZFSet.{u}) : Prop where
  sub : O ⊆ lab p t
  ne : ∃ x, x ∈ O
  thin : 𝓗 t O
  big : zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums O)
  right : zfNat (lh t) ∈ T → ∀ d ∈ nums O, ∀ α ∈ a, D.Right Y α (lh t) d
  all : zfNat (lh t) ∈ T → ∀ m ≥ n₀,
    D.HasBig (lh t) (m + 1) (D.rightOn Y (a ∪ b) (lh t) (nums (lab p t))) →
      D.BigAt (lh t) m (nums O) ∧ ∀ d ∈ nums O, ∀ α ∈ b, D.Right Y α (lh t) d

/-- The definition of thinner sets of labels in the model. -/
def ThinOn (D : Params M) (V : Set ZFSet.{u}) (𝓗 : ZFSet.{u} → ZFSet.{u} → Prop)
    (T Y p a n b t O : ZFSet.{u}) : Prop :=
  O ⊆ lab p t ∧ (∃ x ∈ O, x ∈ ZFSet.omega) ∧ 𝓗 t O ∧ (dom t ∈ T →
    ZFSet.pair (dom t) (ZFSet.pair n O) ∈ D.β ∧
    (∀ d ∈ O, ∀ α ∈ a, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)) ∧
    ∀ m ∈ ZFSet.omega.{u}, n ⊆ m → ∀ R ∈ V,
      ZFSet.pair (dom t) (ZFSet.pair (insert m m) R) ∈ D.β →
      (∀ d ∈ ZFSet.omega.{u}, d ∈ R → d ∈ lab p t ∧
        (∀ α ∈ a, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)) ∧
        ∀ α ∈ b, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y)) →
      ZFSet.pair (dom t) (ZFSet.pair m O) ∈ D.β ∧
        ∀ d ∈ O, ∀ α ∈ b, (ZFSet.pair (ZFSet.pair α (dom t)) d ∈ D.E ↔ α ∈ Y))

/-- Sets of labels are given by elements of the model. -/
private theorem exists_nums (hp : D.IsTree p) (ht : t ∈ p) {A : Set ℕ} (hA : A ⊆ nums (lab p t)) :
    ∃ R ∈ V, R ⊆ lab p t ∧ nums R = A := by
  obtain ⟨R, hRV, hR⟩ := finite_mem (V := V) (((Set.finite_lt_nat (D.N (lh t))).subset
    fun d hd ↦ lt_of_lab hp.sub ht (hA hd)).image zfNat.{u}) (Set.image_subset_iff.mpr
      fun n _ ↦ zfNat_mem n)
  refine ⟨R, hRV, fun x hx ↦ ?_, Set.ext fun d ↦ (hR _).trans zfNat_injective.mem_set_image⟩
  obtain ⟨d, hd, rfl⟩ := (hR x).mp hx
  exact hA hd

/-- The two descriptions of thinner sets of labels agree. -/
theorem thinOn_iff {𝓗 : ZFSet.{u} → ZFSet.{u} → Prop} {O : ZFSet.{u}} (hp : D.IsTree p)
    (ht : t ∈ p) :
    ThinOn D V 𝓗 T Y p a (zfNat n₀) b t O ↔ ThinAt D 𝓗 T Y p a n₀ b t O := by
  have hlab {R : ZFSet.{u}} (hR : R ⊆ lab p t) : R ⊆ ZFSet.omega ∧ R ⊆ zfNat (D.N (lh t)) := by
    have h1 : R ⊆ ZFSet.omega := fun d hd ↦ (ZFSet.mem_sep.mp (hR hd)).1
    refine ⟨h1, fun d hd ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (h1 hd)
    exact zfNat_mem_iff.mpr (lt_of_lab hp.sub ht (hR hd))
  have hr {R b : ZFSet.{u}} (hR : R ⊆ ZFSet.omega) :
      (∀ d ∈ R, ∀ α ∈ b, (ZFSet.pair (ZFSet.pair α (zfNat (lh t))) d ∈ D.E ↔ α ∈ Y)) ↔
        ∀ d ∈ nums R, ∀ α ∈ b, D.Right Y α (lh t) d := by
    refine ⟨fun h d hd ↦ h _ hd, fun h d hd ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hR hd)
    exact h k hd
  rw [ThinOn, dom_eq (hp.seq ht)]
  constructor
  · rintro ⟨h1, ⟨x, hx, -⟩, h3, h4⟩
    have hO := (hlab h1).1
    refine ⟨h1, ⟨x, hx⟩, h3, fun hT ↦ ((D.mem_β _ _ _).mp (h4 hT).1).2,
      fun hT ↦ (hr hO).mp (h4 hT).2.1, fun hT m hm hbig ↦ ?_⟩
    obtain ⟨A, hA, hAb⟩ := hbig
    obtain ⟨R, hRV, hR, hRn⟩ := exists_nums (V := V) hp ht fun d hd ↦ (hA hd).1
    obtain ⟨h5, h6⟩ := (h4 hT).2.2 _ (zfNat_mem_omega m) (zfNat_subset_iff.mpr hm) R hRV
      ((D.mem_β _ (m + 1) _).mpr ⟨(hlab hR).2, hRn ▸ hAb⟩) fun d hd hdR ↦ by
        obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
        obtain ⟨h7, h8⟩ := hA (hRn ▸ hdR : d ∈ A)
        exact ⟨h7, fun α hα ↦ h8 α (ZFSet.mem_union.mpr (.inl hα)),
          fun α hα ↦ h8 α (ZFSet.mem_union.mpr (.inr hα))⟩
    exact ⟨((D.mem_β _ _ _).mp h5).2, (hr hO).mp h6⟩
  · intro h
    have hO := hlab h.sub
    obtain ⟨x, hx⟩ := h.ne
    refine ⟨h.sub, ⟨x, hx, hO.1 hx⟩, h.thin, fun hT ↦ ⟨(D.mem_β _ _ _).mpr ⟨hO.2, h.big hT⟩,
      (hr hO.1).mpr (h.right hT), fun m hm hnm R hRV hbig hR ↦ ?_⟩⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨h5, h6⟩ := h.all hT m (zfNat_subset_iff.mp hnm) ⟨nums R, fun d hd ↦ by
      obtain ⟨h7, h8, h9⟩ := hR _ (zfNat_mem_omega d) hd
      exact ⟨h7, fun α hα ↦ (ZFSet.mem_union.mp hα).elim (h8 α) (h9 α)⟩,
        ((D.mem_β _ (m + 1) _).mp hbig).2⟩
    exact ⟨(D.mem_β _ _ _).mpr ⟨hO.2, h5⟩, (hr hO.1).mpr h6⟩

/-- Thinner sets of labels are definable. -/
theorem definable_thinOn {𝓗 : ZFSet.{u} → ZFSet.{u} → Prop} (h𝓗 : Definable2 V 𝓗)
    (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) (ha : a ∈ V) :
    Definable3 V fun b t O ↦ ThinOn D V 𝓗 T Y p a (zfNat n₀) b t O := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hE := hMV D.E_mem
  have hβ := hMV D.β_mem
  have hn := zfNat_mem (M := V) n₀
  unfold ThinOn
  zfdef [h𝓗]
  all_goals exact .lab (.const hpV) (.var _)

/-- Thinner sets of labels exist. -/
theorem exists_thinAt (hp : D.IsTree p) (hpV : p ∈ V)
    {𝓗 : ZFSet.{u} → ZFSet.{u} → Prop} (ht : t ∈ p)
    (hbig : zfNat (lh t) ∈ T →
      D.HasBig (lh t) (n₀ + 1) (D.rightOn Y a (lh t) (nums (lab p t))))
    (h1 : zfNat (lh t) ∉ T → ∀ O ∈ V, O ⊆ lab p t → (∃ x, x ∈ O) → ∃ O' ⊆ O, (∃ x, x ∈ O') ∧ 𝓗 t O')
    (h2 : zfNat (lh t) ∈ T → ∀ m ≥ n₀, ∀ O ∈ V, O ⊆ lab p t →
      D.BigAt (lh t) (m + 1) (nums O) → ∃ O' ⊆ O, D.BigAt (lh t) m (nums O') ∧ 𝓗 t O') :
    ∃ O ∈ powersetIn V ZFSet.omega, ThinAt D 𝓗 T Y p a n₀ b t O := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have htV := trans hpV ht
  -- A right set of labels to be thinned out.
  have hbase : ∃ R ∈ V, R ⊆ lab p t ∧ (∃ x, x ∈ R) ∧ (zfNat (lh t) ∈ T →
      D.BigAt (lh t) (n₀ + 1) (nums R) ∧ (∀ d ∈ nums R, ∀ α ∈ a, D.Right Y α (lh t) d) ∧
      ∀ m ≥ n₀, D.HasBig (lh t) (m + 1) (D.rightOn Y (a ∪ b) (lh t) (nums (lab p t))) →
        D.BigAt (lh t) (m + 1) (nums R) ∧ ∀ d ∈ nums R, ∀ α ∈ b, D.Right Y α (lh t) d) := by
    by_cases hjT : zfNat (lh t) ∈ T
    · by_cases hg : D.HasBig (lh t) (n₀ + 1) (D.rightOn Y (a ∪ b) (lh t) (nums (lab p t)))
      · obtain ⟨B, hB⟩ := D.sys.bounded (lh t)
        classical
        let Q (m : ℕ) : Prop :=
          n₀ ≤ m ∧ D.HasBig (lh t) (m + 1) (D.rightOn Y (a ∪ b) (lh t) (nums (lab p t)))
        have hle {m : ℕ} (h : Q m) : m ≤ B := by
          obtain ⟨-, A, -, hA⟩ := h
          have := hB _ _ hA
          omega
        have hQ : Q n₀ := ⟨le_rfl, hg⟩
        obtain ⟨hm, A, hA, hAb⟩ := Nat.findGreatest_spec (P := Q) (hle hQ) hQ
        obtain ⟨R, hRV, hR, rfl⟩ := exists_nums (V := V) hp ht fun d hd ↦ (hA hd).1
        obtain ⟨d, hd⟩ := hAb.nonempty
        refine ⟨R, hRV, hR, ⟨_, hd⟩, fun _ ↦ ⟨hAb.mono (by omega), fun d hd α hα ↦
          (hA hd).2 α (ZFSet.mem_union.mpr (.inl hα)), fun m hnm hm ↦ ⟨hAb.mono ?_, fun d hd α hα ↦
            (hA hd).2 α (ZFSet.mem_union.mpr (.inr hα))⟩⟩⟩
        exact Nat.succ_le_succ (Nat.le_findGreatest (P := Q) (hle ⟨hnm, hm⟩) ⟨hnm, hm⟩)
      · obtain ⟨A, hA, hAb⟩ := hbig hjT
        obtain ⟨R, hRV, hR, rfl⟩ := exists_nums (V := V) hp ht fun d hd ↦ (hA hd).1
        obtain ⟨d, hd⟩ := hAb.nonempty
        refine ⟨R, hRV, hR, ⟨_, hd⟩, fun _ ↦ ⟨hAb, fun d hd ↦ (hA hd).2, fun m hnm hm ↦ ?_⟩⟩
        obtain ⟨A, hA, hAb⟩ := hm
        exact (hg ⟨A, hA, hAb.mono (by omega)⟩).elim
    · obtain ⟨d, hd⟩ := hp.next t ht
      exact ⟨lab p t, lab_mem hpV htV, fun _ h ↦ h, ⟨_, mem_nums_lab.mpr hd⟩,
        fun h ↦ (hjT h).elim⟩
  obtain ⟨R, hRV, hR, hne, hRT⟩ := hbase
  obtain ⟨O, hO, hOne, hOH, hOm⟩ := exists_uniform (D := D) (𝓗 := 𝓗 t) (n₀ := n₀) (O := R)
    (j := lh t) (τ := zfNat (lh t) ∈ T) (fun hjT ↦ (hRT hjT).1)
    (fun hjT ↦ h1 hjT R hRV hR hne)
    fun hjT m hm ↦ h2 hjT m hm R hRV hR
  have hOp : O ⊆ lab p t := fun _ hx ↦ hR (hO hx)
  have hOω : O ⊆ ZFSet.omega := fun _ hx ↦ (ZFSet.mem_sep.mp (hOp hx)).1
  have hOV : O ∈ V := by
    have hfin : {x | x ∈ O}.Finite := by
      refine ((Set.finite_lt_nat (D.N (lh t))).image zfNat).subset fun x hx ↦ ?_
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp (hOω hx)
      exact ⟨d, lt_of_lab hp.sub ht (hOp hx), rfl⟩
    obtain ⟨O', hO'V, hO'⟩ := finite_mem hfin fun x hx ↦ trans hω (hOω hx)
    exact (ZFSet.ext hO' : O' = O) ▸ hO'V
  refine ⟨O, (mem_powersetIn hω).mpr ⟨hOV, hOω⟩, hOp, hOne, hOH, fun hjT ↦ ?_, fun hjT d hd ↦ ?_,
    fun hjT m hm hb ↦ ?_⟩
  · exact hOm hjT n₀ le_rfl (hRT hjT).1
  · exact (hRT hjT).2.1 d (hO hd)
  · obtain ⟨h3, h4⟩ := (hRT hjT).2.2 m hm hb
    exact ⟨hOm hjT m hm h3, fun d hd ↦ h4 d (hO hd)⟩

/-- Avoiding the fixed values almost everywhere, in terms of the elements of `ω`. -/
theorem misses_iff {K ξ : ZFSet.{u}} : (∀ α ∈ aleph1In M, ξ ⊆ α → ∃ k ∈ ZFSet.omega.{u},
    ∀ j ∈ ZFSet.omega.{u}, k ⊆ j → ∀ v ∈ ZFSet.omega.{u},
      ZFSet.pair α (ZFSet.pair j v) ∈ D.x → ZFSet.pair j v ∉ D.fixedValues T K) ↔
    ∀ α ∈ aleph1In M, ξ ⊆ α →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x α (D.fixedValues T K) (zfNat j) := by
  refine forall₂_congr fun α hα ↦ imp_congr_right fun _ ↦ ?_
  rw [Filter.eventually_atTop]
  constructor
  · rintro ⟨k, hk, h⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, fun j hj v hv ↦ h _ (zfNat_mem_omega j) (zfNat_subset_iff.mpr hj) v
      (((pair_mem_x hα).mp hv) ▸ zfNat_mem_omega _) hv⟩
  · rintro ⟨k, h⟩
    refine ⟨_, zfNat_mem_omega k, fun j hj hkj v _ hv ↦ ?_⟩
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact h j (zfNat_subset_iff.mp hkj) v hv

/-- **Mixtures of assignments.** Suppose that `Φ` gives, for each set `b` of indices, thinner sets
of labels at the nodes of a condition of length at least `l`. Then there is a smaller condition
whose sets of labels are those for one set `b` in each of a sequence of blocks of levels, with ends
in a given infinite set. -/
theorem IsCond.exists_mixture (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite)
    {𝓗 : ZFSet.{u} → ZFSet.{u} → Prop} {Φ : ZFSet.{u}} (hΦ : Φ ∈ V)
    (hΦs : Φ ⊆ ZFSet.prod (powersetIn V (aleph1In M)) (ZFSet.prod p ZFSet.omega))
    (hΦl : ∀ b t d, ZFSet.pair b (ZFSet.pair t d) ∈ Φ → l ≤ lh t)
    (hO : ∀ {b t}, b ∈ powersetIn V (aleph1In M) → t ∈ p → l ≤ lh t →
      ThinAt D 𝓗 T Y p a n₀ b t (sectionOf (sectionOf Φ b) t)) {B : ZFSet.{u}} (hB : B ∈ V)
    (hBi : ∀ n, ∃ k, n ≤ k ∧ zfNat k ∈ B) :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      ∃ ℓ : ℕ → ℕ, StrictMono ℓ ∧ ℓ 0 = l ∧ (∀ n, zfNat (ℓ (n + 1)) ∈ B) ∧
        ∀ n, ∃ b ∈ powersetIn V (aleph1In M), ∀ t ∈ q, ℓ n ≤ lh t → lh t < ℓ (n + 1) →
          lab q t = sectionOf (sectionOf Φ b) t := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have hx := hMV D.family.mem
  have hpt := hp.tree
  let A := powersetIn V (aleph1In M)
  have hAV : A ∈ V := powersetIn_mem h1V
  let O (b t : ZFSet.{u}) := sectionOf (sectionOf Φ b) t
  let S (b : ZFSet.{u}) := sectionOf Φ b
  have hSV {b} (hb : b ∈ V) : S b ∈ V := sectionOf_mem hΦ hb
  have hSp {b z : ZFSet.{u}} (hz : z ∈ S b) : ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u}, z = ZFSet.pair t d ∧
      ZFSet.pair b (ZFSet.pair t d) ∈ Φ := by
    have hz := mem_sectionOf.mp hz
    obtain ⟨t, ht, d, hd, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hΦs hz)).2
    exact ⟨t, ht, d, hd, rfl, hz⟩
  have hS {b t : ZFSet.{u}} (_ : b ∈ A) (d : ℕ) : ZFSet.pair t (zfNat d) ∈ S b ↔
      t ∈ p ∧ l ≤ lh t ∧ d ∈ nums (O b t) := by
    have he : d ∈ nums (O b t) ↔ ZFSet.pair t (zfNat d) ∈ S b := mem_sectionOf
    refine ⟨fun h ↦ ⟨?_, hΦl b t _ (mem_sectionOf.mp h), he.mpr h⟩, fun h ↦ he.mp h.2.2⟩
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hΦs (mem_sectionOf.mp h))).2).1
  have h0V : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have hs0 : ({∅} : ZFSet.{u}) ∈ V := singleton_empty_mem
  have hSl {b t : ZFSet.{u}} (hb : b ∈ A) (i : ℕ) (hne : (labels (single (S b)) i t).Nonempty) :
      t ∈ p ∧ l ≤ lh t ∧ labels (single (S b)) i t = nums (O b t) := by
    rw [labels_single] at hne ⊢
    obtain ⟨d, hi, hd⟩ := hne
    obtain ⟨ht, hl, -⟩ := (hS hb d).mp hd
    exact ⟨ht, hl, Set.ext fun d ↦ ⟨fun h ↦ ((hS hb d).mp h.2).2.2,
      fun h ↦ ⟨hi, (hS hb d).mpr ⟨ht, hl, h⟩⟩⟩⟩
  have hStame {b : ZFSet.{u}} (hb : b ∈ A) : D.Tame T (single (S b)) := by
    refine ⟨fun i t _ d hd ↦ ?_, fun i t _ hjT hne ↦ ?_⟩
    · obtain ⟨ht, hl, he⟩ := hSl hb i ⟨d, hd⟩
      exact lt_of_lab hpt.sub ht ((hO hb ht hl).sub (he ▸ hd : d ∈ nums (O b t)))
    · obtain ⟨ht, hl, he⟩ := hSl hb i hne
      exact he ▸ ((hO hb ht hl).big hjT).card_fixed
  -- The countable ordinal beyond which the functions avoid the fixed values.
  have hfix := definable_fixedValues (D := D) hMV hT
  let Q (b ξ : ZFSet.{u}) : Prop := ∃ K ∈ V, (∀ y ∈ V, y ∈ K ↔ ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u},
      y = ZFSet.pair ∅ (ZFSet.pair t d) ∧ ZFSet.pair b (ZFSet.pair t d) ∈ Φ) ∧
    ∀ α ∈ aleph1In M, ξ ⊆ α → ∃ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, k ⊆ j →
      ∀ v ∈ ZFSet.omega.{u}, ZFSet.pair α (ZFSet.pair j v) ∈ D.x →
        ZFSet.pair j v ∉ D.fixedValues T K
  have hQd : Definable2 V Q := by unfold Q; zfdef [hfix]
  have hQ {b : ZFSet.{u}} (hb : b ∈ A) (ξ : ZFSet.{u}) : Q b ξ ↔ ∀ α ∈ aleph1In M, ξ ⊆ α →
      ∀ᶠ j : ℕ in Filter.atTop, Misses D.x α (D.fixedValues T (single (S b))) (zfNat j) := by
    have hKV : single (S b) ∈ V := prod_mem hs0 (hSV (trans hAV hb))
    have hK (y : ZFSet.{u}) : y ∈ single (S b) ↔ ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u},
        y = ZFSet.pair ∅ (ZFSet.pair t d) ∧ ZFSet.pair b (ZFSet.pair t d) ∈ Φ := by
      refine ZFSet.mem_prod.trans ⟨?_, ?_⟩
      · rintro ⟨_, ho, _, hz, rfl⟩
        obtain ⟨t, ht, d, hd, rfl, h⟩ := hSp hz
        exact ⟨t, ht, d, hd, ZFSet.mem_singleton.mp ho ▸ rfl, h⟩
      · rintro ⟨t, ht, d, hd, rfl, h⟩
        exact ⟨_, ZFSet.mem_singleton.mpr rfl, _, mem_sectionOf.mpr h, rfl⟩
    constructor
    · rintro ⟨K, hKV', hKi, h⟩
      have : K = single (S b) := ZFSet.ext fun y ↦
        ⟨fun hy ↦ (hK y).mpr ((hKi y (trans hKV' hy)).mp hy),
          fun hy ↦ (hKi y (trans hKV hy)).mpr ((hK y).mp hy)⟩
      exact misses_iff.mp (this ▸ h)
    · exact fun h ↦ ⟨_, hKV, fun y _ ↦ hK y, misses_iff.mpr h⟩
  obtain ⟨δ, hδ, h0δ, hδc⟩ := exists_height (V := V) (Ξ := ZFSet.pairSep Q A (aleph1In M)) hAV
    (pairSep_mem hQd hAV h1V) (omega_subset_aleph1In ZFSet.omega_zero) fun b hb ↦ by
      obtain ⟨ξ, hξ, h⟩ := (hStame hb).exists_index hv hMV hT
        (prod_mem hs0 (hSV (trans hAV hb)))
      exact ⟨ξ, hv.aleph1 ▸ hξ, ZFSet.mem_pairSep.mpr ⟨b, hb, ξ, hξ, rfl, (hQ hb ξ).mpr h⟩⟩
  have hδ' : δ ∈ aleph1In M := hv.aleph1 ▸ hδ
  have hδV : δ ∈ V := trans h1V hδ'
  have hδs : δ ⊆ aleph1In M := isOrdinal_aleph1In.isTransitive.subset_of_mem hδ'
  obtain ⟨e, he, hef, hepr, heq, hes'⟩ := exists_enumeration hδ h0δ
  -- The initial segments of the enumeration.
  let b (n : ℕ) : ZFSet.{u} := ZFSet.sep (fun α ↦ ∃ i ∈ zfNat.{u} n, ZFSet.pair i α ∈ e) δ
  have hbδ (n : ℕ) : b n ⊆ δ := ZFSet.sep_subset
  have hbA (n : ℕ) : b n ∈ A := (mem_powersetIn h1V).mpr
    ⟨sep_mem_of_definable (by have := zfNat_mem (M := V) n; zfdef) hδV,
      fun _ h ↦ hδs (hbδ n h)⟩
  have hbf (n : ℕ) : {z | z ∈ b n}.Finite := by
    refine ((Set.finite_lt_nat n).image fun i ↦ apply e (zfNat i)).subset fun α hα ↦ ?_
    obtain ⟨i, hi, hiα⟩ := (ZFSet.mem_sep.mp hα).2
    obtain ⟨i, hi', rfl⟩ := mem_zfNat_nat_iff.mp hi
    exact ⟨i, hi', (heq hiα).symm⟩
  have hbm {n i : ℕ} (hi : i < n) : apply e (zfNat i) ∈ b n :=
    ZFSet.mem_sep.mpr ⟨apply_mem_codomain hef (zfNat_mem_omega i), _, zfNat_mem_iff.mpr hi, hepr i⟩
  let H := ZFSet.pairSep (fun n z ↦ ∃ b ∈ A, (∀ α ∈ b, ∃ i ∈ n, ZFSet.pair i α ∈ e) ∧
    (∀ i ∈ n, ∀ α ∈ δ, ZFSet.pair i α ∈ e → α ∈ b) ∧ ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u},
      z = ZFSet.pair t d ∧ ZFSet.pair b (ZFSet.pair t d) ∈ Φ)
    ZFSet.omega (ZFSet.prod p ZFSet.omega)
  have hH : H ∈ V := pairSep_mem (by zfdef) hω (prod_mem hpV hω)
  have hHs (n : ℕ) : sectionOf H (zfNat n) = S (b n) := by
    refine ZFSet.ext fun z ↦ mem_sectionOf.trans ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨_, -, _, -, he', b', hb', h3, h4, t, ht, d, hd, rfl, h5⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      have : b' = b n := ZFSet.ext fun α ↦ ⟨fun hα ↦ by
        obtain ⟨i, hi, hiα⟩ := h3 α hα
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hef.1 hiα)).2, i, hi, hiα⟩,
        fun hα ↦ by
          obtain ⟨hα, i, hi, hiα⟩ := ZFSet.mem_sep.mp hα
          exact h4 i hi α hα hiα⟩
      exact mem_sectionOf.mpr (this ▸ h5)
    · obtain ⟨t, ht, d, hd, rfl, h5⟩ := hSp hz
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, ZFSet.pair_mem_prod.mpr ⟨ht, hd⟩, rfl,
        b n, hbA n, fun α hα ↦ (ZFSet.mem_sep.mp hα).2,
        fun i hi α hα hiα ↦ ZFSet.mem_sep.mpr ⟨hα, i, hi, hiα⟩, t, ht, d, hd, rfl, h5⟩
  have hHl (n : ℕ) (t : ZFSet.{u}) (d : ℕ) :
      d ∈ labels H n t ↔ t ∈ p ∧ l ≤ lh t ∧ d ∈ nums (O (b n) t) := by
    rw [← hS (hbA n), ← hHs, mem_sectionOf]
    rfl
  have hHe (n : ℕ) {t : ZFSet.{u}} (ht : t ∈ p) (hl : l ≤ lh t) :
      labels H n t = nums (O (b n) t) :=
    Set.ext fun d ↦ (hHl n t d).trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ht, hl, h⟩⟩
  have hmem {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ p) (hl : l ≤ lh t) := hO (hbA n) ht hl
  have hlate (n m : ℕ) : ∃ k, ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T →
      D.BigAt (lh t) m (labels H n t) ∧ ∀ d ∈ labels H n t, ∀ α ∈ b n, D.Right Y α (lh t) d := by
    obtain ⟨k, hk⟩ := hp.big_right (b := a ∪ b n) (fun α hα ↦ (ZFSet.mem_union.mp hα).elim
      (fun h ↦ ha h) fun h ↦ hδs (hbδ n h)) ((haf.union (hbf n)).subset fun α hα ↦
        ZFSet.mem_union.mp hα) (max m n₀ + 1)
    refine ⟨max k l, fun t ht hl hjT ↦ ?_⟩
    have hl' : l ≤ lh t := by omega
    obtain ⟨h3, h4⟩ := (hmem ht hl').all hjT (max m n₀) (le_max_right _ _)
      (hk t ht (by omega) hjT)
    rw [hHe n ht hl']
    exact ⟨h3.mono (le_max_left _ _), h4⟩
  have hmix : D.Mixable T Y p l n₀ H e := by
    refine {
      node := fun n t ⟨d, hd⟩ ↦ ⟨((hHl n t d).mp hd).1, ((hHl n t d).mp hd).2.1⟩
      nonempty := fun n t ht hl ↦ by
        obtain ⟨x, hx⟩ := (hmem ht hl).ne
        obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp ((hmem ht hl).sub hx)).1
        exact ⟨d, (hHe n ht hl).symm ▸ hx⟩
      labels_sub := fun n t ht hl d hd ↦ (hmem ht hl).sub (hHe n ht hl ▸ hd : d ∈ nums (O (b n) t))
      bigAt := fun n t ht hl hjT ↦ (hHe n ht hl).symm ▸ (hmem ht hl).big hjT
      big := fun n m ↦ (hlate n m).imp fun k hk t ht hl hjT ↦ (hk t ht hl hjT).1
      right := fun n i hi ↦ (hlate n 0).imp fun k hk t ht hl hjT d hd ↦
        (hk t ht hl hjT).2 d hd _ (hbm hi) }
  have hef' : ZFSet.IsFunc ZFSet.omega (aleph1In M) e := isFunc_mono_right hef hδs
  have hmiss (n : ℕ) (α : ZFSet.{u}) (hα : α ∈ aleph1In M) (hδα : δ ⊆ α) :
      ∀ᶠ j : ℕ in Filter.atTop,
        Misses D.x α (D.fixedValues T (single (sectionOf H (zfNat n)))) (zfNat j) := by
    obtain ⟨ξ, hξ, hξb⟩ := hδc _ (hbA n) (hbf n) (hbδ n)
    obtain ⟨_, -, _, -, he', hQb⟩ := ZFSet.mem_pairSep.mp hξb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [hHs]
    exact (hQ (hbA n) ξ).mp hQb α hα fun _ hx ↦
      hδα ((isOrdinal_aleph1In.mem hδ).isTransitive.subset_of_mem hξ hx)
  obtain ⟨q, hqV, hq, hqp, hql, -, ℓ, hℓ, hℓ0, hℓB, hℓq⟩ := hmix.exists_mix hv hMV hT hY hpt hpV
    hH he hef' hδ' hes' hmiss hB hBi
  refine ⟨q, hqV, hq, hqp, hql, ℓ, hℓ, hℓ0, hℓB, fun n ↦ ⟨b n, hbA n, fun t ht hn hn' ↦ ?_⟩⟩
  have hl : l ≤ lh t := hℓ0 ▸ (hℓ.monotone (Nat.zero_le n)).trans hn
  exact eq_of_nums ZFSet.sep_subset
    (fun _ hx ↦ (ZFSet.mem_sep.mp ((hmem (hqp ht) hl).sub hx)).1)
      ((hℓq n t ht hn hn').trans (hHe n (hqp ht) hl))

/-- **Thinning.** If big sets of labels can be thinned out to sets with a definable property at the
cost of one in the exponent, then below a condition there is one all of whose sets of labels have
the property from a given level on. Moreover only right labels are used for finitely many given
functions, if this leaves big sets of labels. -/
theorem IsCond.exists_thin (hp : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V)
    (hY : Y ∈ V) (hpV : p ∈ V) (haV : a ∈ V) (ha : a ⊆ aleph1In M) (haf : {z | z ∈ a}.Finite)
    {𝓗 : ZFSet.{u} → ZFSet.{u} → Prop} (h𝓗 : Definable2 V 𝓗)
    (hbig : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T →
      D.HasBig (lh t) (n₀ + 1) (D.rightOn Y a (lh t) (nums (lab p t))))
    (h1 : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∉ T → ∀ O ∈ V, O ⊆ lab p t → (∃ x, x ∈ O) →
      ∃ O' ⊆ O, (∃ x, x ∈ O') ∧ 𝓗 t O')
    (h2 : ∀ t ∈ p, l ≤ lh t → zfNat (lh t) ∈ T → ∀ m ≥ n₀, ∀ O ∈ V, O ⊆ lab p t →
      D.BigAt (lh t) (m + 1) (nums O) → ∃ O' ⊆ O, D.BigAt (lh t) m (nums O') ∧ 𝓗 t O') :
    ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ l → t ∈ q) ∧
      ∀ t ∈ q, l ≤ lh t → 𝓗 t (lab q t) ∧ (zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t)) ∧
        ∀ d ∈ nums (lab q t), ∀ α ∈ a, D.Right Y α (lh t) d) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h1V : aleph1In M ∈ V := hMV aleph1In_mem
  have hlV := zfNat_mem (M := V) l
  have hpt := hp.tree
  let A := powersetIn V (aleph1In M)
  have hAV : A ∈ V := powersetIn_mem h1V
  let Pω := powersetIn V ZFSet.omega.{u}
  have hPω : Pω ∈ V := powersetIn_mem hω
  have hthin := definable_thinOn (D := D) (n₀ := n₀) h𝓗 hMV hT hY hpV haV
  obtain ⟨Φ, hΦ, hΦf, hΦs⟩ := exists_selector_of_definable (prod_mem hAV hpV) hPω
    (P := fun z O ↦ ∀ b ∈ A, ∀ t ∈ p, z = ZFSet.pair b t → zfNat l ⊆ dom t →
      ThinOn D V 𝓗 T Y p a (zfNat n₀) b t O) (by zfdef [hthin]) fun z hz ↦ by
      obtain ⟨b, hb, t, ht, rfl⟩ := ZFSet.mem_prod.mp hz
      by_cases hl : l ≤ lh t
      · obtain ⟨O, hO, h⟩ := exists_thinAt (n₀ := n₀) (T := T) (𝓗 := 𝓗) hpt hpV ht
          (b := b) (hbig t ht hl) (h1 t ht hl) (h2 t ht hl)
        refine ⟨O, hO, fun b' hb' t' ht' he _ ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (thinOn_iff hpt ht).mpr h
      · refine ⟨∅, (mem_powersetIn hω).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩,
          fun b' hb' t' ht' he hl' ↦ (hl ?_).elim⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact zfNat_subset_iff.mp (dom_eq (hpt.seq ht) ▸ hl')
  -- The assignment for all sets of indices.
  let Ψ := ZFSet.pairSep (fun b z ↦ ∃ t ∈ p, ∃ d ∈ ZFSet.omega.{u}, z = ZFSet.pair t d ∧
    zfNat l ⊆ dom t ∧ ∃ O ∈ Pω, ZFSet.pair (ZFSet.pair b t) O ∈ Φ ∧ d ∈ O) A
      (ZFSet.prod p ZFSet.omega)
  have hΨ {b t d : ZFSet.{u}} : ZFSet.pair b (ZFSet.pair t d) ∈ Ψ ↔ b ∈ A ∧ t ∈ p ∧ l ≤ lh t ∧
      d ∈ ZFSet.omega ∧ d ∈ apply Φ (ZFSet.pair b t) := by
    have hOP (hb : b ∈ A) (ht : t ∈ p) : (∃ O ∈ Pω, ZFSet.pair (ZFSet.pair b t) O ∈ Φ ∧ d ∈ O) ↔
        d ∈ apply Φ (ZFSet.pair b t) := by
      have hz := ZFSet.pair_mem_prod.mpr ⟨hb, ht⟩
      have hm := pair_apply_mem (isFunction_of_isFunc hΦf) ((dom_eq_of_isFunc hΦf).symm ▸ hz)
      exact ⟨fun ⟨O, _, h, hd⟩ ↦ (isFunction_of_isFunc hΦf).2 _ _ _ h hm ▸ hd,
        fun h ↦ ⟨_, apply_mem_codomain hΦf hz, hm, h⟩⟩
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hb, ht, hl, hd, h⟩ ↦ ⟨b, hb, _,
      ZFSet.pair_mem_prod.mpr ⟨ht, hd⟩, rfl, t, ht, d, hd, rfl,
        dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr hl, (hOP hb ht).mpr h⟩⟩
    rintro ⟨_, hb, _, -, he, t, ht, d, hd, he', hl, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    rw [dom_eq (hpt.seq ht), zfNat_subset_iff] at hl
    exact ⟨hb, ht, hl, hd, (hOP hb ht).mp h⟩
  have hO {b t : ZFSet.{u}} (hb : b ∈ A) (ht : t ∈ p) (hl : l ≤ lh t) :
      ThinAt D 𝓗 T Y p a n₀ b t (sectionOf (sectionOf Ψ b) t) := by
    have h := (thinOn_iff hpt ht).mp
      (hΦs _ (ZFSet.pair_mem_prod.mpr ⟨hb, ht⟩) b hb t ht rfl
        (dom_eq (hpt.seq ht) ▸ zfNat_subset_iff.mpr hl))
    have he : sectionOf (sectionOf Ψ b) t = apply Φ (ZFSet.pair b t) := ZFSet.ext fun d ↦
      mem_sectionOf.trans (mem_sectionOf.trans (hΨ.trans ⟨fun h ↦ h.2.2.2.2,
        fun hd ↦ ⟨hb, ht, hl, (ZFSet.mem_sep.mp (h.sub hd)).1, hd⟩⟩))
    exact he ▸ h
  obtain ⟨q, hqV, hq, hqp, hql, ℓ, hℓ, hℓ0, -, hℓq⟩ := hp.exists_mixture (l := l) (n₀ := n₀) hv hMV
    hT hY hpV ha haf (pairSep_mem (by zfdef) hAV (prod_mem hpV hω))
    (fun z hz ↦ by
      obtain ⟨b, hb, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hb, hy⟩)
    (fun _ _ _ h ↦ (hΨ.mp h).2.2.1) hO hω fun n ↦ ⟨n, le_rfl, zfNat_mem_omega n⟩
  refine ⟨q, hqV, hq, hqp, hql, fun t ht hl ↦ ?_⟩
  obtain ⟨n, hn, hn'⟩ := exists_block hℓ (j := lh t) (by omega)
  obtain ⟨b, hb, h⟩ := hℓq n
  rw [h t ht hn hn']
  have := hO hb (hqp ht) hl
  exact ⟨this.thin, fun hjT ↦ ⟨this.big hjT, this.right hjT⟩⟩

end Params

end TopologyByExample.Forcing.CreatureQSet
