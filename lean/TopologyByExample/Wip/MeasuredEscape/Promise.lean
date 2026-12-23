/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MeasuredEscape.Core
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Promises

A promise is given by finitely many partial functions, which choose a point at each level, and a set
`G` of pairs of a level and a point. A smaller condition keeps the promise if its labels at the
chosen points have the values given by `G`, unless the values are fixed already. If all nodes of a
level of `C` decide one of two numbers, then one of the two numbers has the property that for each
promise there is a smaller condition which keeps the promise and decides this number: otherwise we
could join two promises.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet.Params

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {Y B 𝒯 G K C f i u₀ v w : ZFSet.{u}} {l L n : ℕ}

/-- The nodes of `C` comparable with `v` lie in a member of `B` paired in `𝒯` with `i`. -/
def Marked (B 𝒯 C v i : ZFSet.{u}) : Prop :=
  ∃ a ∈ B, ZFSet.pair a i ∈ 𝒯 ∧ ∀ x ∈ C, (x ⊆ v ∨ v ⊆ x) → x ∈ a

/-- The first index and the level determine the chosen point. -/
def Chooses (f : ZFSet.{u}) : Prop :=
  ∀ c ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ p ∈ ZFSet.omega.{u}, ∀ p' ∈ ZFSet.omega.{u},
    ZFSet.pair (ZFSet.pair c j) p ∈ f → ZFSet.pair (ZFSet.pair c j) p' ∈ f → p = p'

/-- The condition `C'` is contained in `C`, above the node `u`. It keeps the promise given by `f`,
`K` and `G` between the levels `l` and `L`, where its nodes decide `i`, and it has the labels of `C`
from there on. -/
def Keeps (D : Params M) (B 𝒯 G K n l u L i f C C' : ZFSet.{u}) : Prop :=
  C' ∈ B ∧ u ∈ C' ∧ (∀ t ∈ C', t ∈ C ∧ (t ⊆ u ∨ u ⊆ t)) ∧
  (∀ t ∈ C', l ⊆ dom t → ZFSet.pair (dom t) (ZFSet.pair n (lab C' t)) ∈ D.β ∧
    (dom t ∈ L → ∀ p ∈ ZFSet.omega.{u}, (∃ c ∈ K, ZFSet.pair (ZFSet.pair c (dom t)) p ∈ f) →
      (¬∀ d ∈ lab C t, ∀ d' ∈ lab C t, ZFSet.pair (ZFSet.pair (dom t) p) d ∈ D.values ↔
        ZFSet.pair (ZFSet.pair (dom t) p) d' ∈ D.values) →
      ∀ d ∈ lab C' t, (ZFSet.pair (ZFSet.pair (dom t) p) d ∈ D.values ↔
        ZFSet.pair (dom t) p ∈ G))) ∧
  (∀ t ∈ C', L ⊆ dom t → ∀ d ∈ ZFSet.omega.{u}, snoc t d ∈ C → snoc t d ∈ C') ∧
  ∀ v ∈ C', dom v = L → Marked B 𝒯 C v i

/-- For each promise some smaller condition keeps it and decides `i`. -/
def Allowed (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M) (B 𝒯 G K n l u i C : ZFSet.{u}) :
    Prop :=
  ∃ L ∈ ZFSet.omega.{u}, l ∈ L ∧ ∀ f ∈ powersetIn V (ZFSet.prod
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega) ZFSet.omega), Chooses f →
      ∃ C' ∈ B, D.Keeps B 𝒯 G K n l u L i f C C'

/-- The condition `C'` keeping a promise is definable. -/
theorem definable_keeps (hMV : M ⊆ V) (hB : B ∈ V) : DefinablePred V fun ρ ↦
    D.Keeps B (ρ 9) (ρ 8) (ρ 10) (ρ 6) (ρ 5) (ρ 7) (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hβ := hMV D.β_mem
  have hval := hMV D.values_mem
  unfold Keeps Marked
  zfdef [definable_snoc]
  all_goals first
    | exact .lab (.var _) (.var _)
    | exact snoc_mem_model

/-- The numbers allowed for all promises are definable. -/
theorem definable_allowed (hMV : M ⊆ V) (hB : B ∈ V) {E 𝔉 : ZFSet.{u}} (hE : E ∈ V) (h𝔉 : 𝔉 ∈ V) :
    DefinablePred V fun ρ ↦ ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair j (ρ 0) ∈ E ∧
      ∃ m ∈ ZFSet.omega.{u}, ρ 2 ⊆ m ∧ ∃ C ∈ B, ZFSet.pair (ZFSet.pair (ρ 1) m) C ∈ 𝔉 ∧
        Allowed V D B (ρ 6) (ρ 5) (ρ 7) (ρ 3) (ρ 2) (ρ 4) (ρ 0) C := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hβ := hMV D.β_mem
  have hval := hMV D.values_mem
  have hF := powersetIn_mem (prod_mem (prod_mem hω hω) hω)
  unfold Allowed Chooses Keeps Marked
  zfdef [definable_snoc]
  all_goals first
    | exact .lab (.var _) (.var _)
    | exact snoc_mem_model

/-- Marks are inherited by longer nodes. -/
theorem Marked.mono (h : Marked B 𝒯 C v i) (hC : D.IsTree C) (hw : w ∈ C) (hvw : v ⊆ w)
    (hv : v ∈ C) : Marked B 𝒯 C w i := by
  obtain ⟨a, ha, hai, h⟩ := h
  refine ⟨a, ha, hai, fun x hx hxw ↦ h x hx ?_⟩
  rcases hxw with hxw | hwx
  · exact finSeqs_prefix_linear (hC.seq hx) (hC.seq hv) (hC.seq hw) hxw hvw
  · exact .inr fun _ hz ↦ hwx (hvw hz)

/-- The chosen points on a level are few. -/
private theorem exists_few {k : ℕ} (hf : Chooses f) (j : ℕ) : ∃ s : Finset ℕ, s.card ≤ k ∧
    ∀ p : ℕ, (∃ c ∈ zfNat.{u} k, ZFSet.pair (ZFSet.pair c (zfNat j)) (zfNat p) ∈ f) → p ∈ s := by
  classical
  have hg (c : ℕ) : ∃ q : ℕ, ∀ p : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat c) (zfNat j)) (zfNat p) ∈ f → p = q := by
    by_cases h : ∃ q : ℕ, ZFSet.pair (ZFSet.pair (zfNat c) (zfNat j)) (zfNat q) ∈ f
    · obtain ⟨q, hq⟩ := h
      exact ⟨q, fun p hp ↦ zfNat_injective (hf _ (zfNat_mem_omega c) _ (zfNat_mem_omega j) _
        (zfNat_mem_omega p) _ (zfNat_mem_omega q) hp hq)⟩
    · exact ⟨0, fun p hp ↦ (h ⟨p, hp⟩).elim⟩
  choose g hg using hg
  refine ⟨(Finset.range k).image g, Finset.card_image_le.trans (Finset.card_range k).le, ?_⟩
  rintro p ⟨c, hc, h⟩
  obtain ⟨c, hc, rfl⟩ := mem_zfNat_nat_iff.mp hc
  exact Finset.mem_image.mpr ⟨c, Finset.mem_range.mpr (zfNat_mem_iff.mp hc), (hg c p h).symm⟩

/-- **One number is allowed for all promises.** -/
theorem IsCond.exists_allowed (hC : D.IsCond ZFSet.omega Y C) (hv : D.Valid V) (hMV : M ⊆ V)
    (hCV : C ∈ V) (hu : u₀ ∈ C) (hul : lh u₀ = l) (hl : 1 ≤ l) {k : ℕ} (hk : 4 * k ≤ l)
    (hbig : ∀ t ∈ C, l ≤ lh t → D.BigAt (lh t) (n + 3) (nums (lab C t))) {m₀ m₁ L₀ : ℕ}
    (hL : ∀ v ∈ C, lh v = L₀ → Marked (D.conds V ZFSet.omega Y) 𝒯 C v (zfNat m₀) ∨
      Marked (D.conds V ZFSet.omega Y) 𝒯 C v (zfNat m₁)) :
    ∃ m, (m = m₀ ∨ m = m₁) ∧ Allowed V D (D.conds V ZFSet.omega Y) 𝒯 G (zfNat k) (zfNat n)
      (zfNat l) u₀ (zfNat m) C := by
  classical
  have hCt := hC.tree
  let L := max L₀ (l + 1)
  have hL' : ∀ v ∈ C, lh v = L → Marked (D.conds V ZFSet.omega Y) 𝒯 C v (zfNat m₀) ∨
      Marked (D.conds V ZFSet.omega Y) 𝒯 C v (zfNat m₁) := fun v hv hvl ↦ by
    obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := L₀) (hCt.seq hv) (by omega)
    have hwC := hCt.down v hv w hw hwv
    exact (hL w hwC hwl).imp (fun h ↦ h.mono hCt hv hwv hwC) fun h ↦ h.mono hCt hv hwv hwC
  by_contra! hno
  have hbad (m : ℕ) (hm : m = m₀ ∨ m = m₁) : ∃ f, Chooses f ∧ ∀ C' ∈ D.conds V ZFSet.omega Y,
      ¬D.Keeps (D.conds V ZFSet.omega Y) 𝒯 G (zfNat k) (zfNat n) (zfNat l) u₀ (zfNat L) (zfNat m) f
        C C' := by
    have := hno m hm
    unfold Allowed at this
    push Not at this
    obtain ⟨f, -, hf, h⟩ := this _ (zfNat_mem_omega L) (zfNat_mem_iff.mpr (by omega))
    exact ⟨f, hf, h⟩
  obtain ⟨f₀, hf₀, h₀⟩ := hbad m₀ (.inl rfl)
  obtain ⟨f₁, hf₁, h₁⟩ := hbad m₁ (.inr rfl)
  let P (f : ZFSet.{u}) (j p : ℕ) : Prop :=
    ∃ c ∈ zfNat.{u} k, ZFSet.pair (ZFSet.pair c (zfNat j)) (zfNat p) ∈ f
  let y := ZFSet.sep (fun z ↦ ∃ j p : ℕ, z = ZFSet.pair (zfNat j) (zfNat p) ∧ (P f₀ j p ∨ P f₁ j p))
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hy {j p : ℕ} : ZFSet.pair (zfNat j) (zfNat p) ∈ y ↔ P f₀ j p ∨ P f₁ j p := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr
      ⟨zfNat_mem_omega j, zfNat_mem_omega p⟩, j, p, rfl, h⟩⟩
    rintro ⟨-, j', p', he, h⟩
    obtain ⟨hj, hp⟩ := ZFSet.pair_inj.mp he
    rwa [zfNat_injective hj, zfNat_injective hp]
  let U := ZFSet.pairSep (Marked (D.conds V ZFSet.omega Y) 𝒯 C) C ZFSet.omega
  have hU {v : ZFSet.{u}} {m : ℕ} (hv : v ∈ C) : ZFSet.pair v (zfNat m) ∈ U ↔
      Marked (D.conds V ZFSet.omega Y) 𝒯 C v (zfNat m) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun h ↦ ⟨v, hv, _, zfNat_mem_omega m, rfl, h⟩⟩
    rintro ⟨_, -, _, -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  obtain ⟨C', hC'V, hC', huC', hsub, hb, htop, m, hm, hmU⟩ := hC.exists_obeying (G := G) (U := U)
    (y := y) (L := L) (m₀ := m₀) (m₁ := m₁) hCV hu hul hl (by omega) hbig (fun j hj ↦ by
      obtain ⟨s₀, hs₀, h₀⟩ := exists_few (k := k) hf₀ j
      obtain ⟨s₁, hs₁, h₁⟩ := exists_few (k := k) hf₁ j
      refine ⟨s₀ ∪ s₁, ?_, fun p hp ↦ Finset.mem_union.mpr ((hy.mp hp).imp (h₀ p) (h₁ p))⟩
      have := Finset.card_union_le s₀ s₁
      omega) fun v hv hvl ↦ (hL' v hv hvl).imp (hU hv).mpr (hU hv).mpr
  have hC'B : C' ∈ D.conds V ZFSet.omega Y := (mem_conds_of_valid hMV hv).mpr ⟨hC'V, hC'⟩
  have hC't := hC'.tree
  have key (f : ZFSet.{u}) (hf : ∀ j p, P f j p → P f₀ j p ∨ P f₁ j p) :
      D.Keeps (D.conds V ZFSet.omega Y) 𝒯 G (zfNat k) (zfNat n) (zfNat l) u₀ (zfNat L) (zfNat m) f
        C C' := by
    refine ⟨hC'B, huC', fun t ht ↦ mem_cone.mp (hsub ht), fun t ht hlt ↦ ?_, fun t ht hLt d hd hdC ↦
      ?_, fun v hv hvL ↦ ?_⟩
    · rw [dom_eq (hC't.seq ht)] at hlt ⊢
      obtain ⟨h3, h4⟩ := hb t ht (zfNat_subset_iff.mp hlt)
      refine ⟨(D.mem_β _ _ _).mpr ⟨fun d hd ↦ ?_, h3⟩, fun hLt p hp hpf hs d hd ↦ ?_⟩
      · obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
        exact zfNat_mem_iff.mpr (lt_of_lab hC't.sub ht hd)
      · obtain ⟨p, rfl⟩ := mem_omega_iff.mp hp
        obtain ⟨d, rfl⟩ := mem_omega_iff.mp (ZFSet.mem_sep.mp hd).1
        exact h4 (zfNat_mem_iff.mp hLt) p (hy.mpr (hf _ _ hpf)) hs d hd
    · obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd
      rw [dom_eq (hC't.seq ht)] at hLt
      exact htop t ht (zfNat_subset_iff.mp hLt) d hdC
    · rw [dom_eq (hC't.seq hv)] at hvL
      exact (hU (cone_sub (hsub hv))).mp (hmU v hv (zfNat_injective hvL))
  rcases hm with rfl | rfl
  exacts [h₀ C' hC'B (key f₀ fun _ _ ↦ .inl), h₁ C' hC'B (key f₁ fun _ _ ↦ .inr)]

end TopologyByExample.Forcing.CreatureQSet.Params
