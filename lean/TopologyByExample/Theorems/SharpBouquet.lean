/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricBouquet

/-!
# Nondiscrete-label bouquets over metrizable Lipham models

Given a first-countable, perfectly normal, paracompact Hausdorff model `Y` with a closed
discrete family of ports `P` and a distinguished port `p₀ ∈ P`, we equip the port-bouquet
carrier `(B ⊕ (P \ {p₀})) ⊕ (B × (Y \ P))` with a topology in which:

* away from `P`, each copy `(Y \ P) × {b}` is an open copy of `Y \ P`;
* along `base '' B`, basic neighbourhoods are product collars `U × V` (`U ∈ 𝓝 p₀`, `V ∈ 𝓝 b`);
* at each shared port `q ∈ P \ {p₀}`, neighbourhoods are uniform tubes `B × U` (`U ∈ 𝓝 q`),
  except optionally at one chosen port `p₁ ∈ P \ {p₀}` (`loose = true`), where each copy may
  use its own neighbourhood `U_b ∈ 𝓝 p₁`.

When `loose = false`, first countability holds exactly when `B` is first countable; when
`loose = true` and `B` is first countable and infinite, first countability fails at `p₁` while
the Fréchet–Urysohn property still holds. In both regimes, paracompactness (for paracompact
Hausdorff `B`), complete normality, perfect normality, biconnectedness, dispersion behaviour,
category, and non-Lindelöfness transfer cleanly, while `B` embeds as a closed subspace.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample

/-! ### Auxiliary lemmas on `FanDecoration` and regular first-countable bases -/

namespace FanDecoration

open BiconnectedBridge ApexWedge

/-- Gluing a first-countable space and the metrizable punctured fan along closed discrete
marks preserves first countability. -/
instance firstCountable {J : Type} {U : Ultrafilter J} {Y : Type} [TopologicalSpace Y]
    [FirstCountableTopology Y]
    {F : LiphamBouquet.IndexedFrame U Y} (R : Row F) :
    FirstCountableTopology (Space R) := by
  constructor
  intro x
  cases x with
  | extra z hz =>
    let g : ↥(marksᶜ : Set Z) → Space R := right ∘ Subtype.val
    have hg : IsOpenEmbedding g := by
      refine ⟨(rightClosed R).isEmbedding.comp IsEmbedding.subtypeVal, ?_⟩
      have hr : range g = right '' marksᶜ := by
        ext w; simp only [range_comp, Subtype.range_coe_subtype, mem_compl_iff, mem_image,
            mem_ofPred_eq, Subtype.exists, Prod.exists, g]
      rw [hr]
      exact open_right R (closed_marks _ Subset.rfl).isOpen_compl Subset.rfl
    have hz' : z ∈ marksᶜ := fun hm ↦ hz ⟨⟨z, hm⟩, rfl⟩
    have heq : g ⟨z, hz'⟩ = extra z hz := by
      simp only [g, comp_apply, right, dite_eq_right hz]
    rw [← heq, ← hg.map_nhds_eq]
    infer_instance
  | left y =>
    by_cases hm : y ∈ R.f '' marks
    · obtain ⟨m, hm', rfl⟩ := hm
      let Dm : Set Y := (R.f '' (marks \ {m}))ᶜ
      have hDm_open : IsOpen Dm := (R.closed _ sdiff_subset).isOpen_compl
      have hDm_mem : R.f m ∈ Dm := by
        rintro ⟨z, ⟨_, hne⟩, he⟩
        exact hne (R.inj he)
      let Em : Set Z := (marks \ {m})ᶜ
      have hEm_open : IsOpen Em := (closed_marks _ sdiff_subset).isOpen_compl
      have hEm_mem : m ∈ Em := fun h ↦ h.2 rfl
      obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 (R.f m))
      obtain ⟨v, hv⟩ := Filter.exists_antitone_basis (𝓝 m)
      let U (n : ℕ) : Set Y := interior (u n) ∩ Dm
      let V (n : ℕ) : Set Z := interior (v n) ∩ Em
      let W (n : ℕ) : Set (Space R) := (left '' U n) ∪ (right '' V n)
      have hU_open (n : ℕ) : IsOpen (U n) := isOpen_interior.inter hDm_open
      have hV_open (n : ℕ) : IsOpen (V n) := isOpen_interior.inter hEm_open
      have hU_mem (n : ℕ) : R.f m ∈ U n :=
        ⟨mem_interior_iff_mem_nhds.mpr (hu.mem n), hDm_mem⟩
      have hV_mem (n : ℕ) : m ∈ V n :=
        ⟨mem_interior_iff_mem_nhds.mpr (hv.mem n), hEm_mem⟩
      have hW_open (n : ℕ) : IsOpen (W n) := by
        rw [ApexWedge.open_iff]
        constructor
        · convert hU_open n using 1
          ext a
          simp only [W, mem_preimage, mem_union, mem_image]
          constructor
          · rintro (⟨b, hb, hba⟩ | ⟨z, hz, hza⟩)
            · exact left.inj hba ▸ hb
            · obtain ⟨i, hi1, hi2⟩ := (ApexWedge.cross Subtype.val_injective a z).mp hza.symm
              have him : i.val = m := by
                by_contra hne
                exact hz.2 ⟨hi2 ▸ i.property, hi2 ▸ hne⟩
              have ha : a = R.f m := hi1.symm.trans (by simp only [comp_apply, him])
              exact ha ▸ hU_mem n
          · intro ha
            exact Or.inl ⟨a, ha, rfl⟩
        · convert hV_open n using 1
          ext z
          simp only [W, mem_preimage, mem_union, mem_image]
          constructor
          · rintro (⟨a, ha, haz⟩ | ⟨z', hz', hzz⟩)
            · obtain ⟨i, hi1, hi2⟩ := (ApexWedge.cross Subtype.val_injective a z).mp haz
              have him : i.val = m := by
                by_contra hne
                exact ha.2 ⟨i.val, ⟨i.property, hne⟩, hi1⟩
              exact (hi2.symm.trans him) ▸ hV_mem n
            · exact (rightClosed R).injective hzz ▸ hz'
          · intro hz
            exact Or.inr ⟨z, hz, rfl⟩
      have hbasis : (𝓝 (left (R.f m) : Space R)).HasBasis (fun _ : ℕ ↦ True) W := by
        refine ⟨fun O ↦ ⟨fun hO ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨G, hGO, hGo, hGm⟩ := mem_nhds_iff.mp hO
          obtain ⟨n₁, hn₁⟩ := hu.mem_iff.mp
            ((hGo.preimage continuous_left).mem_nhds hGm)
          have hGm' : right m ∈ G := by
            have hgl : (right m : Space R) = left (R.f m) :=
              ApexWedge.glue Subtype.val_injective ⟨m, hm'⟩
            rwa [hgl]
          obtain ⟨n₂, hn₂⟩ := hv.mem_iff.mp
            ((hGo.preimage continuous_right).mem_nhds hGm')
          refine ⟨max n₁ n₂, trivial, ?_⟩
          rintro _ (⟨a, ha, rfl⟩ | ⟨z, hz, rfl⟩)
          · exact hGO (hn₁ (hu.antitone (le_max_left n₁ n₂) (interior_subset ha.1)))
          · exact hGO (hn₂ (hv.antitone (le_max_right n₁ n₂) (interior_subset hz.1)))
        · exact mem_of_superset ((hW_open n).mem_nhds (Or.inl ⟨R.f m, hU_mem n, rfl⟩)) hn
      exact hbasis.isCountablyGenerated
    · let g : ↥((R.f '' marks)ᶜ : Set Y) → Space R := left ∘ Subtype.val
      have hg : IsOpenEmbedding g := by
        refine ⟨(leftClosed R).isEmbedding.comp IsEmbedding.subtypeVal, ?_⟩
        have hr : range g = left '' (R.f '' marks)ᶜ := by
          ext w; simp only [range_comp, Subtype.range_coe_subtype, mem_compl_iff, mem_image,
              Subtype.exists, Prod.exists, not_exists, not_and, mem_ofPred_eq, g]
        rw [hr, ApexWedge.open_iff]
        constructor
        · rw [preimage_image_eq _ (leftClosed R).injective]
          exact (R.closed _ Subset.rfl).isOpen_compl
        · convert isOpen_empty (X := Z) using 1
          apply eq_empty_iff_forall_notMem.mpr
          rintro z ⟨a, ha, he⟩
          obtain ⟨i, hi1, _⟩ := (ApexWedge.cross Subtype.val_injective a z).mp he
          exact ha ⟨i.val, i.property, hi1⟩
      have heq : g ⟨y, hm⟩ = left y := rfl
      rw [← heq, ← hg.map_nhds_eq]
      infer_instance

end FanDecoration

/-! ### Nested regular neighbourhood bases in first-countable regular $T_1$ spaces -/

namespace SharpBouquet

private theorem exists_nested_basis {Y : Type*} [TopologicalSpace Y]
    [FirstCountableTopology Y] [RegularSpace Y]
    (y : Y) {D : Set Y} (hD : IsOpen D) (hyD : y ∈ D) :
    ∃ U : ℕ → Set Y,
      (∀ n, IsOpen (U n)) ∧
      (∀ n, y ∈ U n) ∧
      (∀ n, U n ⊆ D) ∧
      (∀ n, closure (U (n + 1)) ⊆ U n) ∧
      (𝓝 y).HasBasis (fun _ : ℕ ↦ True) U := by
  obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 y)
  have step (S : Set Y) (hS : S ∈ 𝓝 y) :
      ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ closure V ⊆ S := by
    obtain ⟨K, hKn, hKc, hKS⟩ := exists_mem_nhds_isClosed_subset hS
    obtain ⟨V, hVK, hVo, hyV⟩ := mem_nhds_iff.mp hKn
    exact ⟨V, hVo, hyV, (closure_minimal hVK hKc).trans hKS⟩
  let next (n : ℕ) (S : {s : Set Y // IsOpen s ∧ y ∈ s ∧ s ⊆ D}) :
      {s : Set Y // IsOpen s ∧ y ∈ s ∧ s ⊆ D} := by
    have hmem : S.val ∩ B (n + 1) ∈ 𝓝 y :=
      inter_mem (S.property.1.mem_nhds S.property.2.1) (hB.mem (n + 1))
    let V := (step _ hmem).choose
    have hV := (step _ hmem).choose_spec
    exact ⟨V, hV.1, hV.2.1,
      (subset_closure.trans hV.2.2).trans (inter_subset_left.trans S.property.2.2)⟩
  let init : {s : Set Y // IsOpen s ∧ y ∈ s ∧ s ⊆ D} :=
    ⟨interior (B 0) ∩ D, isOpen_interior.inter hD,
      ⟨mem_interior_iff_mem_nhds.mpr (hB.mem 0), hyD⟩, inter_subset_right⟩
  let seq : ℕ → {s : Set Y // IsOpen s ∧ y ∈ s ∧ s ⊆ D} :=
    Nat.rec init (fun n prev ↦ next n prev)
  refine ⟨fun n ↦ (seq n).val, fun n ↦ (seq n).property.1, fun n ↦ (seq n).property.2.1,
    fun n ↦ (seq n).property.2.2, ?_, ?_⟩
  · intro n
    have hspec := (step ((seq n).val ∩ B (n + 1))
      (inter_mem ((seq n).property.1.mem_nhds (seq n).property.2.1) (hB.mem (n + 1)))).choose_spec
    exact hspec.2.2.trans inter_subset_left
  · refine ⟨fun O ↦ ⟨fun hO ↦ ?_, fun ⟨n, _, hn⟩ ↦
      mem_of_superset ((seq n).property.1.mem_nhds (seq n).property.2.1) hn⟩⟩
    obtain ⟨n, hn⟩ := hB.mem_iff.mp hO
    refine ⟨n, trivial, ?_⟩
    cases n with
    | zero => exact (inter_subset_left.trans interior_subset).trans hn
    | succ k =>
      have hspec := (step ((seq k).val ∩ B (k + 1))
        (inter_mem ((seq k).property.1.mem_nhds (seq k).property.2.1) (hB.mem (k + 1)))).choose_spec
      exact ((subset_closure.trans hspec.2.2).trans inter_subset_right).trans hn

private theorem nested_antitone {Y : Type*} [TopologicalSpace Y] {U : ℕ → Set Y}
    (hstep : ∀ n, closure (U (n + 1)) ⊆ U n) : Antitone U :=
  antitone_nat_of_succ_le fun n ↦ subset_closure.trans (hstep n)

private theorem nested_iInter_eq_singleton {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {y : Y} {U : ℕ → Set Y} (hy : ∀ n, y ∈ U n)
    (hbasis : (𝓝 y).HasBasis (fun _ : ℕ ↦ True) U) :
    ⋂ n, U n = {y} := by
  ext z
  simp only [mem_iInter, mem_singleton_iff]
  refine ⟨fun hz ↦ ?_, fun h n ↦ h ▸ hy n⟩
  by_contra hne
  obtain ⟨n, _, hn⟩ := hbasis.mem_iff.mp
    ((isClosed_singleton (x := z)).isOpen_compl.mem_nhds (Ne.symm hne))
  exact hn (hz n) rfl

/-! ### Definition and topology of `SharpBouquet.Space` -/

open PortBouquet

/-- Wrapper around `PortBouquet.Space B p₀` equipped with the nondiscrete-label bouquet topology.
When `loose = false`, all shared ports use uniform tube neighbourhoods; when `loose = true`,
the single port `p₁` uses the final (fan) topology instead. -/
structure Space {Y : Type} {P : Set Y} (B : Type*) (p₀ : P)
    (p₁ : Other p₀) (loose : Bool) where
  /-- Underlying point in the port-bouquet carrier. -/
  val : PortBouquet.Space B p₀

private theorem other_ext {Y : Type} {P : Set Y} {p₀ : P} {q r : Other p₀}
    (h : q.point = r.point) : q = r := by
  cases q; cases r; cases h; rfl

section Carrier

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)

/-- The `b`-th copy of `Y` inside the bouquet. -/
def copy (b : B) (y : Y) : Space B p₀ p₁ loose := ⟨PortBouquet.copy B p₀ b y⟩

/-- The spine inclusion of the label space `B` at the replaced port `p₀`. -/
def base (b : B) : Space B p₀ p₁ loose := ⟨PortBouquet.base B p₀ b⟩

/-- A shared port other than `p₀`. -/
def shared (q : Other p₀) : Space B p₀ p₁ loose := ⟨PortBouquet.shared B p₀ q⟩

/-- Projection onto the model `Y`. -/
def project (x : Space B p₀ p₁ loose) : Y := PortBouquet.project B p₀ x.val

@[simp] theorem project_copy (b : B) (y : Y) :
    project B p₀ p₁ loose (copy B p₀ p₁ loose b y) = y :=
  PortBouquet.project_copy B p₀ b y

@[simp] theorem copy_base (b : B) :
    copy B p₀ p₁ loose b p₀.val = base B p₀ p₁ loose b :=
  congrArg Space.mk (PortBouquet.copy_base B p₀ b)

@[simp] theorem copy_shared (b : B) (q : Other p₀) :
    copy B p₀ p₁ loose b q.point.val = shared B p₀ p₁ loose q :=
  congrArg Space.mk (PortBouquet.copy_shared B p₀ b q)

@[simp] theorem project_base (b : B) :
    project B p₀ p₁ loose (base B p₀ p₁ loose b) = p₀.val := by
  rw [← copy_base, project_copy]

@[simp] theorem project_shared (q : Other p₀) :
    project B p₀ p₁ loose (shared B p₀ p₁ loose q) = q.point.val := by
  cases q with
  | mk pt hne => rfl

theorem injective_copy (b : B) : Injective (copy B p₀ p₁ loose b) :=
  LeftInverse.injective (project_copy B p₀ p₁ loose b)

theorem injective_base : Injective (base B p₀ p₁ loose) := fun _ _ h ↦
  Sum.inl.inj (PortAdjunction.spine.inj (congrArg Space.val h))

theorem injective_shared : Injective (shared B p₀ p₁ loose) := fun _ _ h ↦
  Sum.inr.inj (PortAdjunction.spine.inj (congrArg Space.val h))

theorem base_ne_shared (b : B) (q : Other p₀) :
    base B p₀ p₁ loose b ≠ shared B p₀ p₁ loose q := fun h ↦ by
  have := PortAdjunction.spine.inj (congrArg Space.val h)
  cases this

theorem exists_copy [Nonempty B] (x : Space B p₀ p₁ loose) :
    ∃ b y, copy B p₀ p₁ loose b y = x := by
  obtain ⟨b, y, hy⟩ := PortBouquet.exists_copy B p₀ x.val
  exact ⟨b, y, congrArg Space.mk hy⟩

theorem eq_shared_of_project_eq (q : Other p₀) {x : Space B p₀ p₁ loose}
    (h : project B p₀ p₁ loose x = q.point.val) : x = shared B p₀ p₁ loose q := by
  cases x with
  | mk v => exact congrArg Space.mk (PortBouquet.eq_shared_of_project_eq B p₀ q h)

theorem sameCopy {b d : B} {x y : Y}
    (h : copy B p₀ p₁ loose b x = copy B p₀ p₁ loose d y) (hx : x ∉ P) :
    b = d ∧ x = y := by
  have he := congrArg (project B p₀ p₁ loose) h
  simp only [project_copy] at he
  subst y
  have hv := congrArg Space.val h
  simp only [copy, PortBouquet.copy, PortAdjunction.copy, hx, ↓reduceDIte,
    PortAdjunction.bulk.injEq, and_true] at hv
  exact ⟨hv, rfl⟩

theorem copy_eq_base_iff {b d : B} {y : Y} :
    copy B p₀ p₁ loose b y = base B p₀ p₁ loose d ↔ b = d ∧ y = p₀.val := by
  constructor
  · intro h
    have hy : y = p₀.val := by simpa only [project_copy,
        project_base] using congrArg (project B p₀ p₁ loose) h
    subst hy
    rw [copy_base] at h
    exact ⟨injective_base B p₀ p₁ loose h, rfl⟩
  · rintro ⟨rfl, rfl⟩
    exact copy_base B p₀ p₁ loose b

theorem copy_eq_shared_iff {b : B} {y : Y} {q : Other p₀} :
    copy B p₀ p₁ loose b y = shared B p₀ p₁ loose q ↔ y = q.point.val := by
  constructor
  · intro h
    simpa only [project_copy, project_shared] using congrArg (project B p₀ p₁ loose) h
  · rintro rfl
    exact copy_shared B p₀ p₁ loose b q

theorem cases_point (x : Space B p₀ p₁ loose) :
    (∃ b, x = base B p₀ p₁ loose b) ∨
    (∃ q, x = shared B p₀ p₁ loose q) ∨
    (∃ b y, y ∉ P ∧ x = copy B p₀ p₁ loose b y) := by
  cases x with
  | mk v =>
    cases v with
    | spine z =>
      cases z with
      | inl b => exact Or.inl ⟨b, rfl⟩
      | inr q => exact Or.inr (Or.inl ⟨q, rfl⟩)
    | bulk b y =>
      refine Or.inr (Or.inr ⟨b, y.val, y.property, ?_⟩)
      apply congrArg Space.mk
      exact (PortAdjunction.copy_nonport b y).symm

end Carrier

section Topology

variable {Y : Type} {P : Set Y} (B : Type*) (p₀ : P) (p₁ : Other p₀) (loose : Bool)
variable [TopologicalSpace Y] [TopologicalSpace B]

/-- Openness condition for `SharpBouquet.Space`. -/
def OpenCond (W : Set (Space B p₀ p₁ loose)) : Prop :=
  (∀ b : B, IsOpen (copy B p₀ p₁ loose b ⁻¹' W)) ∧
  (∀ b : B, base B p₀ p₁ loose b ∈ W →
    ∃ U V, IsOpen U ∧ IsOpen V ∧ p₀.val ∈ U ∧ b ∈ V ∧
      ∀ d ∈ V, ∀ y ∈ U, copy B p₀ p₁ loose d y ∈ W) ∧
  (∀ q : Other p₀, shared B p₀ p₁ loose q ∈ W →
    (loose = true ∧ q = p₁) ∨
    ∃ U, IsOpen U ∧ q.point.val ∈ U ∧ ∀ d : B, ∀ y ∈ U, copy B p₀ p₁ loose d y ∈ W)

instance instTopologicalSpace : TopologicalSpace (Space B p₀ p₁ loose) where
  IsOpen := OpenCond B p₀ p₁ loose
  isOpen_univ := ⟨fun _ ↦ isOpen_univ,
    fun _ _ ↦ ⟨univ, univ, isOpen_univ, isOpen_univ, trivial, trivial, fun _ _ _ _ ↦ trivial⟩,
    fun _ _ ↦ Or.inr ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun b ↦ (hs.1 b).inter (ht.1 b), fun b hb ↦ ?_, fun q hq ↦ ?_⟩
    · obtain ⟨U₁, V₁, hU₁, hV₁, hp₁, hb₁, h₁⟩ := hs.2.1 b hb.1
      obtain ⟨U₂, V₂, hU₂, hV₂, hp₂, hb₂, h₂⟩ := ht.2.1 b hb.2
      exact ⟨U₁ ∩ U₂, V₁ ∩ V₂, hU₁.inter hU₂, hV₁.inter hV₂, ⟨hp₁, hp₂⟩, ⟨hb₁, hb₂⟩,
        fun d hd y hy ↦ ⟨h₁ d hd.1 y hy.1, h₂ d hd.2 y hy.2⟩⟩
    · rcases hs.2.2 q hq.1 with hl | ⟨U₁, hU₁, hq₁, h₁⟩
      · exact Or.inl hl
      · rcases ht.2.2 q hq.2 with hl | ⟨U₂, hU₂, hq₂, h₂⟩
        · exact Or.inl hl
        · exact Or.inr ⟨U₁ ∩ U₂, hU₁.inter hU₂, ⟨hq₁, hq₂⟩,
            fun d y hy ↦ ⟨h₁ d y hy.1, h₂ d y hy.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hq ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1 b
    · obtain ⟨s, hs, hbs⟩ := mem_sUnion.mp hb
      obtain ⟨U, V, hU, hV, hp, hbV, h⟩ := (hS s hs).2.1 b hbs
      exact ⟨U, V, hU, hV, hp, hbV, fun d hd y hy ↦ mem_sUnion.mpr ⟨s, hs, h d hd y hy⟩⟩
    · obtain ⟨s, hs, hqs⟩ := mem_sUnion.mp hq
      rcases (hS s hs).2.2 q hqs with hl | ⟨U, hU, hqU, h⟩
      · exact Or.inl hl
      · exact Or.inr ⟨U, hU, hqU, fun d y hy ↦ mem_sUnion.mpr ⟨s, hs, h d y hy⟩⟩

theorem isOpen_iff {W : Set (Space B p₀ p₁ loose)} :
    IsOpen W ↔ OpenCond B p₀ p₁ loose W := Iff.rfl

theorem continuous_copy (b : B) : Continuous (copy B p₀ p₁ loose b) :=
  continuous_def.mpr fun _ hW ↦ hW.1 b

theorem continuous_base : Continuous (base B p₀ p₁ loose) := by
  rw [continuous_def]
  intro W hW
  rw [isOpen_iff_forall_mem_open]
  intro b hb
  obtain ⟨U, V, _, hV, hp, hbV, h⟩ := hW.2.1 b hb
  refine ⟨V, fun d hd ↦ ?_, hV, hbV⟩
  change base B p₀ p₁ loose d ∈ W
  rw [← copy_base]
  exact h d hd p₀.val hp

theorem continuous_project : Continuous (project B p₀ p₁ loose) := by
  rw [continuous_def]
  intro U hU
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hq ↦ ?_⟩
  · simpa only [preimage_preimage, project_copy, preimage_id'] using hU
  · refine ⟨U, univ, hU, isOpen_univ, ?_, trivial, fun d _ y hy ↦ ?_⟩
    · simpa only [mem_preimage, project_base] using hb
    · simpa only [mem_preimage, project_copy] using hy
  · refine Or.inr ⟨U, hU, ?_, fun d y hy ↦ ?_⟩
    · simpa only [mem_preimage, project_shared] using hq
    · simpa only [mem_preimage, project_copy] using hy

theorem embedding_copy (b : B) : IsEmbedding (copy B p₀ p₁ loose b) :=
  .of_leftInverse (project_copy B p₀ p₁ loose b)
    (continuous_project B p₀ p₁ loose) (continuous_copy B p₀ p₁ loose b)

theorem open_project [Nonempty B] : IsOpenMap (project B p₀ p₁ loose) := by
  intro s hs
  have he : project B p₀ p₁ loose '' s = ⋃ b, copy B p₀ p₁ loose b ⁻¹' s := by
    ext y
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨b, z, rfl⟩ := exists_copy B p₀ p₁ loose w
      rw [project_copy]
      exact mem_iUnion.mpr ⟨b, hw⟩
    · intro h
      obtain ⟨b, hb⟩ := mem_iUnion.mp h
      exact ⟨_, hb, project_copy B p₀ p₁ loose b y⟩
  rw [he]
  exact isOpen_iUnion fun b ↦ hs.1 b

/-- An open set in one copy avoiding all ports is open in the bouquet. -/
theorem open_copy (b : B) {s : Set Y} (hs : IsOpen s) (hP : ∀ y ∈ s, y ∉ P) :
    IsOpen (copy B p₀ p₁ loose b '' s) := by
  refine ⟨fun d ↦ ?_, fun d hd ↦ ?_, fun q hq ↦ ?_⟩
  · by_cases hbd : b = d
    · subst d
      rwa [preimage_image_eq _ (injective_copy B p₀ p₁ loose b)]
    · convert isOpen_empty (X := Y) using 1
      apply eq_empty_iff_forall_notMem.mpr
      rintro y ⟨a, ha, he⟩
      exact hbd (sameCopy B p₀ p₁ loose he (hP a ha)).1
  · obtain ⟨a, ha, he⟩ := hd
    have hy : a = p₀.val := (copy_eq_base_iff B p₀ p₁ loose).mp he |>.2
    exact (hP a ha (hy ▸ p₀.property)).elim
  · obtain ⟨a, ha, he⟩ := hq
    have hy : a = q.point.val := (copy_eq_shared_iff B p₀ p₁ loose).mp he
    exact (hP a ha (hy ▸ q.point.property)).elim

/-- Product collar neighbourhood of `base '' V` along `U ⊆ Y`. -/
def collar (U : Set Y) (V : Set B) : Set (Space B p₀ p₁ loose) :=
  {x | ∃ d ∈ V, ∃ y ∈ U, x = copy B p₀ p₁ loose d y}

omit [TopologicalSpace Y] [TopologicalSpace B] in
theorem mem_collar_iff {U : Set Y} {V : Set B} (hU : U ∩ P ⊆ {p₀.val})
    {b : B} {y : Y} :
    copy B p₀ p₁ loose b y ∈ collar B p₀ p₁ loose U V ↔ b ∈ V ∧ y ∈ U := by
  constructor
  · rintro ⟨d, hd, z, hz, he⟩
    have hyz : y = z := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he
    subst z
    by_cases hp : y ∈ P
    · have hye : y = p₀.val := hU ⟨hz, hp⟩
      subst hye
      rw [copy_base, copy_base] at he
      exact ⟨injective_base B p₀ p₁ loose he ▸ hd, hz⟩
    · exact ⟨(sameCopy B p₀ p₁ loose he hp).1 ▸ hd, hz⟩
  · rintro ⟨hb, hy⟩
    exact ⟨b, hb, y, hy, rfl⟩

theorem isOpen_collar {U : Set Y} {V : Set B}
    (hUo : IsOpen U) (hVo : IsOpen V) (hU : U ∩ P ⊆ {p₀.val}) :
    IsOpen (collar B p₀ p₁ loose U V) := by
  classical
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hq ↦ ?_⟩
  · have he : copy B p₀ p₁ loose b ⁻¹' collar B p₀ p₁ loose U V = if b ∈ V then U else ∅ := by
      ext y
      rw [mem_preimage, mem_collar_iff B p₀ p₁ loose hU]
      by_cases hb : b ∈ V <;> simp [hb]
    rw [he]
    split <;> [exact hUo; exact isOpen_empty]
  · rw [← copy_base, mem_collar_iff B p₀ p₁ loose hU] at hb
    exact ⟨U, V, hUo, hVo, hb.2, hb.1, fun d hd y hy ↦ ⟨d, hd, y, hy, rfl⟩⟩
  · obtain ⟨d, _, z, hz, he⟩ := hq
    have hzq : z = q.point.val := (copy_eq_shared_iff B p₀ p₁ loose).mp he.symm
    exact (q.ne (Subtype.ext (hU ⟨hz, hzq ▸ q.point.property⟩ |> fun h ↦ hzq.symm.trans h))).elim

theorem closure_collar_subset {U : Set Y} {V : Set B}
    (hU : closure U ∩ P ⊆ {p₀.val}) (hP : ∀ s ⊆ P, IsClosed s) :
    closure (collar B p₀ p₁ loose U V) ⊆ collar B p₀ p₁ loose (closure U) (closure V) := by
  intro x hx
  rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · by_cases hU0 : p₀.val ∈ closure U
    · refine ⟨b, ?_, p₀.val, hU0, (copy_base B p₀ p₁ loose b).symm⟩
      rw [mem_closure_iff]
      intro W hW hbW
      let D := (P \ {p₀.val})ᶜ
      have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
      have hD0 : p₀.val ∈ D := fun h ↦ h.2 rfl
      have hDU : D ∩ P ⊆ {p₀.val} := fun z ⟨hzD, hzP⟩ ↦ by_contra fun hne ↦ hzD ⟨hzP, hne⟩
      obtain ⟨w, hwC, hwK⟩ := mem_closure_iff.mp hx _
        (isOpen_collar B p₀ p₁ loose hDo hW hDU) ⟨b, hbW, p₀.val, hD0, (copy_base _ _ _ _ _).symm⟩
      obtain ⟨d, hdV, z, hzU, rfl⟩ := hwK
      exact ⟨d, ((mem_collar_iff B p₀ p₁ loose hDU).mp hwC).1, hdV⟩
    · exfalso
      let O := (closure U)ᶜ ∩ (P \ {p₀.val})ᶜ
      have hOo : IsOpen O := isClosed_closure.isOpen_compl.inter (hP _ sdiff_subset).isOpen_compl
      have hO0 : p₀.val ∈ O := ⟨hU0, fun h ↦ h.2 rfl⟩
      have hOP : O ∩ P ⊆ {p₀.val} := fun z ⟨hzO, hzP⟩ ↦ by_contra fun hne ↦ hzO.2 ⟨hzP, hne⟩
      obtain ⟨w, hwC, hwK⟩ := mem_closure_iff.mp hx _
        (isOpen_collar B p₀ p₁ loose hOo isOpen_univ hOP)
        ⟨b, trivial, p₀.val, hO0, (copy_base _ _ _ _ _).symm⟩
      obtain ⟨d, _, z, hzU, rfl⟩ := hwK
      exact ((mem_collar_iff B p₀ p₁ loose hOP).mp hwC).2.1 (subset_closure hzU)
  · exfalso
    have hqU : q.point.val ∉ closure U := fun h ↦ q.ne (Subtype.ext (hU ⟨h, q.point.property⟩))
    let O := (closure U)ᶜ ∩ (P \ {q.point.val})ᶜ
    have hOo : IsOpen O := isClosed_closure.isOpen_compl.inter (hP _ sdiff_subset).isOpen_compl
    have hOq : q.point.val ∈ O := ⟨hqU, fun h ↦ h.2 rfl⟩
    have hopen : IsOpen (project B p₀ p₁ loose ⁻¹' O) :=
      hOo.preimage (continuous_project B p₀ p₁ loose)
    obtain ⟨w, hwO, hwK⟩ := mem_closure_iff.mp hx _ hopen (by simpa using hOq)
    obtain ⟨d, _, z, hzU, rfl⟩ := hwK
    exact hwO.1 (by simpa using subset_closure hzU)
  · classical
    have hmem : y ∈ closure (copy B p₀ p₁ loose b ⁻¹' collar B p₀ p₁ loose U V) := by
      rw [mem_closure_iff]
      intro O hO hyO
      have ho := open_copy B p₀ p₁ loose b (hO.inter (hP P Subset.rfl).isOpen_compl) (fun _ h ↦ h.2)
      obtain ⟨w, ⟨z, ⟨hzO, hzP⟩, rfl⟩, hwK⟩ := mem_closure_iff.mp hx _ ho ⟨y, ⟨hyO, hyP⟩, rfl⟩
      exact ⟨z, hzO, hwK⟩
    have hsub : copy B p₀ p₁ loose b ⁻¹' collar B p₀ p₁ loose U V ⊆
        (if b ∈ V then U else ∅) ∪ P := by
      intro z hz
      by_cases hzP : z ∈ P
      · exact Or.inr hzP
      · obtain ⟨d, hd, a, ha, he⟩ := hz
        obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he hzP
        exact Or.inl (by simp only [hd, ↓reduceIte, ha])
    have hy' : y ∈ closure (if b ∈ V then U else ∅ : Set Y) := by
      have h := closure_mono hsub hmem
      rw [closure_union, (hP P Subset.rfl).closure_eq] at h
      exact h.resolve_right hyP
    by_cases hbV : b ∈ V
    · rw [ite_eq_left hbV] at hy'
      exact ⟨b, subset_closure hbV, y, hy', rfl⟩
    · rw [ite_eq_right hbV, closure_empty] at hy'
      exact hy'.elim

/-- Uniform tube neighbourhood of a shared port `q` along `U ⊆ Y`. -/
def tube (q : Other p₀) (U : Set Y) : Set (Space B p₀ p₁ loose) :=
  insert (shared B p₀ p₁ loose q) {x | ∃ d : B, ∃ y ∈ U, x = copy B p₀ p₁ loose d y}

theorem isOpen_tube (q : Other p₀) {U : Set Y} (hUo : IsOpen U) (hqU : q.point.val ∈ U)
    (hU : U ∩ P ⊆ {q.point.val}) :
    IsOpen (tube B p₀ p₁ loose q U) := by
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun r hr ↦ ?_⟩
  · convert hUo using 1
    ext y
    constructor
    · rintro (h | ⟨d, z, hz, he⟩)
      · exact ((copy_eq_shared_iff B p₀ p₁ loose).mp h).symm ▸ hqU
      · have hyz : y = z := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he
        exact hyz ▸ hz
    · intro hy
      exact Or.inr ⟨b, y, hy, rfl⟩
  · rcases hb with h | ⟨d, z, hz, he⟩
    · exact (base_ne_shared B p₀ p₁ loose b q h).elim
    · have hzp : z = p₀.val := (copy_eq_base_iff B p₀ p₁ loose).mp he.symm |>.2
      exact (q.ne (Subtype.ext (hU ⟨hz, hzp ▸ p₀.property⟩ |> fun h ↦ h.symm.trans hzp))).elim
  · have hrq : r = q := by
      rcases hr with h | ⟨d, z, hz, he⟩
      · exact injective_shared B p₀ p₁ loose h
      · have hzr : z = r.point.val := (copy_eq_shared_iff B p₀ p₁ loose).mp he.symm
        exact other_ext (Subtype.ext (hzr.symm.trans (hU ⟨hz, hzr ▸ r.point.property⟩)))
    subst r
    exact Or.inr ⟨U, hUo, hqU, fun d y hy ↦ Or.inr ⟨d, y, hy, rfl⟩⟩

omit [TopologicalSpace Y] [TopologicalSpace B] in
theorem tube_subset_preimage_project (q : Other p₀) {U : Set Y} (hqU : q.point.val ∈ U) :
    tube B p₀ p₁ loose q U ⊆ project B p₀ p₁ loose ⁻¹' U := by
  rintro x (rfl | ⟨d, y, hy, rfl⟩)
  · simpa only [mem_preimage, project_shared] using hqU
  · simpa only [mem_preimage, project_copy] using hy

/-- Star (fan) neighbourhood of the loose shared port `p₁` when `loose = true`. -/
def star (U : B → Set Y) : Set (Space B p₀ p₁ true) :=
  insert (shared B p₀ p₁ true p₁) {x | ∃ d : B, ∃ y ∈ U d, x = copy B p₀ p₁ true d y}

theorem isOpen_star {U : B → Set Y} (hUo : ∀ b, IsOpen (U b))
    (hUp : ∀ b, p₁.point.val ∈ U b) (hUP : ∀ b, U b ∩ P ⊆ {p₁.point.val}) :
    IsOpen (star B p₀ p₁ U) := by
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q hq ↦ ?_⟩
  · convert hUo b using 1
    ext y
    constructor
    · rintro (h | ⟨d, z, hz, he⟩)
      · exact ((copy_eq_shared_iff B p₀ p₁ true).mp h).symm ▸ hUp b
      · have hyz : y = z := by simpa only [project_copy] using congrArg (project B p₀ p₁ true) he
        subst z
        by_cases hp : y ∈ P
        · exact (hUP d ⟨hz, hp⟩).symm ▸ hUp b
        · exact (sameCopy B p₀ p₁ true he hp).1 ▸ hz
    · intro hy
      exact Or.inr ⟨b, y, hy, rfl⟩
  · rcases hb with h | ⟨d, z, hz, he⟩
    · exact (base_ne_shared B p₀ p₁ true b p₁ h).elim
    · have hzp : z = p₀.val := (copy_eq_base_iff B p₀ p₁ true).mp he.symm |>.2
      exact (p₁.ne (Subtype.ext ((hUP d ⟨hz, hzp ▸ p₀.property⟩).symm.trans hzp))).elim
  · have hqp : q = p₁ := by
      rcases hq with h | ⟨d, z, hz, he⟩
      · exact injective_shared B p₀ p₁ true h
      · have hzq : z = q.point.val := (copy_eq_shared_iff B p₀ p₁ true).mp he.symm
        exact other_ext (Subtype.ext (hzq.symm.trans (hUP d ⟨hz, hzq ▸ q.point.property⟩)))
    subst q
    exact Or.inl ⟨rfl, rfl⟩

/-- `base : B → Space B p₀ p₁ loose` is a closed embedding whenever subsets of `P` are closed. -/
theorem isClosedEmbedding_base (hP : ∀ s ⊆ P, IsClosed s) :
    IsClosedEmbedding (base B p₀ p₁ loose) := by
  refine .of_continuous_injective_isClosedMap (continuous_base B p₀ p₁ loose)
    (injective_base B p₀ p₁ loose) ?_
  intro s hs
  rw [← isOpen_compl_iff]
  refine ⟨fun b ↦ ?_, fun b hb ↦ ?_, fun q _ ↦ ?_⟩
  · by_cases hb : b ∈ s
    · have he : copy B p₀ p₁ loose b ⁻¹' (base B p₀ p₁ loose '' s)ᶜ = ({p₀.val} : Set Y)ᶜ := by
        ext y
        simp only [mem_preimage, mem_compl_iff, mem_image, mem_singleton_iff]
        constructor
        · intro h hy
          exact h ⟨b, hb, hy ▸ (copy_base B p₀ p₁ loose b).symm⟩
        · rintro hne ⟨d, _, he⟩
          exact hne ((copy_eq_base_iff B p₀ p₁ loose).mp he.symm).2
      rw [he]
      exact (hP {p₀.val} (singleton_subset_iff.mpr p₀.property)).isOpen_compl
    · have he : copy B p₀ p₁ loose b ⁻¹' (base B p₀ p₁ loose '' s)ᶜ = univ := by
        ext y
        simp only [mem_preimage, mem_compl_iff, mem_image, mem_univ, iff_true]
        rintro ⟨d, hd, he⟩
        exact hb (((copy_eq_base_iff B p₀ p₁ loose).mp he.symm).1 ▸ hd)
      rw [he]
      exact isOpen_univ
  · have hbs : b ∉ s := fun h ↦ hb ⟨b, h, rfl⟩
    refine ⟨univ, sᶜ, isOpen_univ, hs.isOpen_compl, trivial, hbs, fun d hd y _ ↦ ?_⟩
    rintro ⟨e, he, hde⟩
    exact hd (((copy_eq_base_iff B p₀ p₁ loose).mp hde.symm).1 ▸ he)
  · refine Or.inr ⟨({p₀.val} : Set Y)ᶜ,
      (hP {p₀.val} (singleton_subset_iff.mpr p₀.property)).isOpen_compl,
      fun h ↦ q.ne (Subtype.ext h), fun d y hy ↦ ?_⟩
    rintro ⟨e, _, hde⟩
    exact hy ((copy_eq_base_iff B p₀ p₁ loose).mp hde.symm).2

theorem t1Space [T1Space B] [T1Space Y] (hP : ∀ s ⊆ P, IsClosed s) :
    T1Space (Space B p₀ p₁ loose) where
  t1 x := by
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · simpa only [image_singleton] using
        (isClosedEmbedding_base B p₀ p₁ loose hP).isClosedMap {b} isClosed_singleton
    · rw [← isOpen_compl_iff]
      refine ⟨fun d ↦ ?_, fun d _ ↦ ?_, fun r hr ↦ ?_⟩
      · have he : copy B p₀ p₁ loose d ⁻¹' ({shared B p₀ p₁ loose q} : Set _)ᶜ =
            ({q.point.val} : Set Y)ᶜ := by
          ext y
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff,
            copy_eq_shared_iff B p₀ p₁ loose]
        rw [he]
        exact isClosed_singleton.isOpen_compl
      · refine ⟨({q.point.val} : Set Y)ᶜ, univ, isClosed_singleton.isOpen_compl, isOpen_univ,
          fun h ↦ q.ne (Subtype.ext h.symm), trivial, fun e _ y hy he ↦
          hy ((copy_eq_shared_iff B p₀ p₁ loose).mp he)⟩
      · refine Or.inr ⟨({q.point.val} : Set Y)ᶜ, isClosed_singleton.isOpen_compl,
          fun h ↦ hr (congrArg (shared B p₀ p₁ loose) (other_ext (Subtype.ext h))),
          fun e y hy he ↦ hy ((copy_eq_shared_iff B p₀ p₁ loose).mp he)⟩
    · rw [← isOpen_compl_iff]
      refine ⟨fun d ↦ ?_, fun d _ ↦ ?_, fun q _ ↦ ?_⟩
      · by_cases hdb : d = b
        · subst d
          have he : copy B p₀ p₁ loose b ⁻¹' ({copy B p₀ p₁ loose b y} : Set _)ᶜ =
              ({y} : Set Y)ᶜ := by
            ext z
            simp only [mem_preimage, mem_compl_iff, mem_singleton_iff,
              (injective_copy B p₀ p₁ loose b).eq_iff]
          rw [he]
          exact isClosed_singleton.isOpen_compl
        · have he : copy B p₀ p₁ loose d ⁻¹' ({copy B p₀ p₁ loose b y} : Set _)ᶜ = univ := by
            ext z
            simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, mem_univ, iff_true]
            intro h
            exact hdb (sameCopy B p₀ p₁ loose h.symm hyP).1.symm
          rw [he]
          exact isOpen_univ
      · refine ⟨({y} : Set Y)ᶜ, univ, isClosed_singleton.isOpen_compl, isOpen_univ,
          fun h ↦ hyP (h ▸ p₀.property), trivial, fun e _ z hz he ↦
          hz (by simpa using congrArg (project B p₀ p₁ loose) he)⟩
      · refine Or.inr ⟨({y} : Set Y)ᶜ, isClosed_singleton.isOpen_compl,
          fun h ↦ hyP (h ▸ q.point.property), fun e z hz he ↦
          hz (by simpa using congrArg (project B p₀ p₁ loose) he)⟩

theorem t2Space [T2Space B] [T2Space Y] (hP : ∀ s ⊆ P, IsClosed s) :
    T2Space (Space B p₀ p₁ loose) where
  t2 x y hxy := by
    by_cases hproj : project B p₀ p₁ loose x ≠ project B p₀ p₁ loose y
    · obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := t2_separation hproj
      exact ⟨_, _, hUo.preimage (continuous_project B p₀ p₁ loose),
        hVo.preimage (continuous_project B p₀ p₁ loose), hxU, hyV, hUV.preimage _⟩
    push Not at hproj
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hzP, rfl⟩
    · rcases cases_point B p₀ p₁ loose y with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨d, z, hzP, rfl⟩
      · have hbd : b ≠ d := fun h ↦ hxy (congrArg _ h)
        obtain ⟨V₁, V₂, hV₁, hV₂, hb₁, hd₂, hdisj⟩ := t2_separation hbd
        let D := (P \ {p₀.val})ᶜ
        have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
        have hD0 : p₀.val ∈ D := fun h ↦ h.2 rfl
        have hDP : D ∩ P ⊆ {p₀.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
        refine ⟨collar B p₀ p₁ loose D V₁, collar B p₀ p₁ loose D V₂,
          isOpen_collar B p₀ p₁ loose hDo hV₁ hDP, isOpen_collar B p₀ p₁ loose hDo hV₂ hDP,
          ⟨b, hb₁, p₀.val, hD0, (copy_base _ _ _ _ _).symm⟩,
          ⟨d, hd₂, p₀.val, hD0, (copy_base _ _ _ _ _).symm⟩, ?_⟩
        rw [disjoint_left]
        rintro w ⟨e₁, he₁, a₁, ha₁, rfl⟩ hw₂
        exact disjoint_left.mp hdisj he₁ ((mem_collar_iff B p₀ p₁ loose hDP).mp hw₂).1
      · simp only [project_base, project_shared] at hproj
        exact (q.ne (Subtype.ext hproj.symm)).elim
      · simp only [project_base, project_copy] at hproj
        exact (hzP (hproj ▸ p₀.property)).elim
    · exact (hxy (eq_shared_of_project_eq B p₀ p₁ loose q
        (hproj.symm.trans (project_shared _ _ _ _ q))).symm).elim
    · rcases cases_point B p₀ p₁ loose y with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨d, z', hz'P, rfl⟩
      · simp only [project_copy, project_base] at hproj
        exact (hzP (hproj.symm ▸ p₀.property)).elim
      · simp only [project_copy, project_shared] at hproj
        exact (hzP (hproj.symm ▸ q.point.property)).elim
      · simp only [project_copy] at hproj
        subst z'
        have hbd : b ≠ d := fun h ↦ hxy (h ▸ rfl)
        let Pc := Pᶜ
        have hPo : IsOpen Pc := (hP P Subset.rfl).isOpen_compl
        refine ⟨copy B p₀ p₁ loose b '' Pc, copy B p₀ p₁ loose d '' Pc,
          open_copy B p₀ p₁ loose b hPo (fun _ h ↦ h),
          open_copy B p₀ p₁ loose d hPo (fun _ h ↦ h),
          ⟨z, hzP, rfl⟩, ⟨z, hzP, rfl⟩, ?_⟩
        rw [disjoint_left]
        rintro w ⟨a₁, ha₁, rfl⟩ ⟨a₂, _, he⟩
        exact hbd (sameCopy B p₀ p₁ loose he.symm ha₁).1

/-! ### Convergence: first countability and Fréchet–Urysohn -/

theorem firstCountable_iff [FirstCountableTopology Y] (hP : ∀ s ⊆ P, IsClosed s) :
    FirstCountableTopology B ↔ FirstCountableTopology (Space B p₀ p₁ false) := by
  constructor
  · intro _
    constructor
    intro x
    rcases cases_point B p₀ p₁ false x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · let D := (P \ {p₀.val})ᶜ
      have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
      have hD0 : p₀.val ∈ D := fun h ↦ h.2 rfl
      have hDP : D ∩ P ⊆ {p₀.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
      obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 p₀.val)
      obtain ⟨v, hv⟩ := Filter.exists_antitone_basis (𝓝 b)
      let U (n : ℕ) := interior (u n) ∩ D
      let V (n : ℕ) := interior (v n)
      let W (n : ℕ) := collar B p₀ p₁ false (U n) (V n)
      have hbasis : (𝓝 (base B p₀ p₁ false b)).HasBasis (fun _ : ℕ ↦ True) W := by
        refine ⟨fun O ↦ ⟨fun hO ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨G, hGO, hGo, hbG⟩ := mem_nhds_iff.mp hO
          obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hUV⟩ := hGo.2.1 b hbG
          obtain ⟨n₁, hn₁⟩ := hu.mem_iff.mp (hU₀.mem_nhds hp₀)
          obtain ⟨n₂, hn₂⟩ := hv.mem_iff.mp (hV₀.mem_nhds hb₀)
          refine ⟨max n₁ n₂, trivial, ?_⟩
          rintro _ ⟨d, hd, y, hy, rfl⟩
          exact hGO (hUV d (hn₂ (hv.antitone (le_max_right n₁ n₂) (interior_subset hd)))
            y (hn₁ (hu.antitone (le_max_left n₁ n₂) (interior_subset hy.1))))
        · have hWo := isOpen_collar B p₀ p₁ false (isOpen_interior.inter hDo) isOpen_interior
            (U := U n) (V := V n) (fun z ⟨hz, hzP⟩ ↦ hDP ⟨hz.2, hzP⟩)
          exact mem_of_superset (hWo.mem_nhds ⟨b, mem_interior_iff_mem_nhds.mpr (hv.mem n),
            p₀.val, ⟨mem_interior_iff_mem_nhds.mpr (hu.mem n), hD0⟩, (copy_base _ _ _ _ _).symm⟩) hn
      exact hbasis.isCountablyGenerated
    · let D := (P \ {q.point.val})ᶜ
      have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
      have hDq : q.point.val ∈ D := fun h ↦ h.2 rfl
      have hDP : D ∩ P ⊆ {q.point.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
      obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 q.point.val)
      let U (n : ℕ) := interior (u n) ∩ D
      let W (n : ℕ) := tube B p₀ p₁ false q (U n)
      have hbasis : (𝓝 (shared B p₀ p₁ false q)).HasBasis (fun _ : ℕ ↦ True) W := by
        refine ⟨fun O ↦ ⟨fun hO ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
        · obtain ⟨G, hGO, hGo, hqG⟩ := mem_nhds_iff.mp hO
          rcases hGo.2.2 q hqG with ⟨hfl, _⟩ | ⟨U₀, hU₀, hq₀, hU⟩
          · cases hfl
          · obtain ⟨n, hn⟩ := hu.mem_iff.mp (hU₀.mem_nhds hq₀)
            refine ⟨n, trivial, ?_⟩
            rintro _ (rfl | ⟨d, y, hy, rfl⟩)
            · exact hGO hqG
            · exact hGO (hU d y (hn (interior_subset hy.1)))
        · have hWo := isOpen_tube B p₀ p₁ false q (isOpen_interior.inter hDo)
            ⟨mem_interior_iff_mem_nhds.mpr (hu.mem n), hDq⟩
            (fun z ⟨hz, hzP⟩ ↦ hDP ⟨hz.2, hzP⟩)
          exact mem_of_superset (hWo.mem_nhds (Or.inl rfl)) hn
      exact hbasis.isCountablyGenerated
    · let g : ↥(Pᶜ : Set Y) → Space B p₀ p₁ false := copy B p₀ p₁ false b ∘ Subtype.val
      have hg : IsOpenEmbedding g := by
        refine ⟨(embedding_copy B p₀ p₁ false b).comp IsEmbedding.subtypeVal, ?_⟩
        have hr : range g = copy B p₀ p₁ false b '' Pᶜ := by ext w; simp only [range_comp,
            Subtype.range_coe_subtype, mem_compl_iff, mem_image, mem_ofPred_eq, g]
        rw [hr]
        exact open_copy B p₀ p₁ false b (hP P Subset.rfl).isOpen_compl (fun _ h ↦ h)
      have heq : g ⟨y, hyP⟩ = copy B p₀ p₁ false b y := rfl
      rw [← heq, ← hg.map_nhds_eq]
      infer_instance
  · intro _
    exact (isClosedEmbedding_base B p₀ p₁ false hP).isEmbedding.firstCountableTopology

theorem frechet_loose [Nonempty B] [FirstCountableTopology Y] [FirstCountableTopology B]
    (hP : ∀ s ⊆ P, IsClosed s) :
    FrechetUrysohnSpace (Space B p₀ p₁ true) := by
  refine ⟨fun A x hx ↦ ?_⟩
  rcases cases_point B p₀ p₁ true x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
  · -- First countable at `base b`
    let D := (P \ {p₀.val})ᶜ
    have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
    have hD0 : p₀.val ∈ D := fun h ↦ h.2 rfl
    have hDP : D ∩ P ⊆ {p₀.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 p₀.val)
    obtain ⟨v, hv⟩ := Filter.exists_antitone_basis (𝓝 b)
    let W (n : ℕ) := collar B p₀ p₁ true (interior (u n) ∩ D) (interior (v n))
    have hWo (n : ℕ) : IsOpen (W n) :=
      isOpen_collar B p₀ p₁ true (isOpen_interior.inter hDo) isOpen_interior
        (fun z ⟨hz, hzP⟩ ↦ hDP ⟨hz.2, hzP⟩)
    have hWb (n : ℕ) : base B p₀ p₁ true b ∈ W n :=
      ⟨b, mem_interior_iff_mem_nhds.mpr (hv.mem n), p₀.val,
        ⟨mem_interior_iff_mem_nhds.mpr (hu.mem n), hD0⟩, (copy_base _ _ _ _ _).symm⟩
    have hex (n : ℕ) : (W n ∩ A).Nonempty := mem_closure_iff.mp hx (W n) (hWo n) (hWb n)
    choose seq hseqW hseqA using hex
    refine ⟨seq, hseqA, ?_⟩
    rw [tendsto_nhds]
    intro O hOo hbO
    obtain ⟨U₀, V₀, hU₀, hV₀, hp₀, hb₀, hUV⟩ := hOo.2.1 b hbO
    obtain ⟨n₁, hn₁⟩ := hu.mem_iff.mp (hU₀.mem_nhds hp₀)
    obtain ⟨n₂, hn₂⟩ := hv.mem_iff.mp (hV₀.mem_nhds hb₀)
    filter_upwards [eventually_ge_atTop (max n₁ n₂)] with n hn
    obtain ⟨d, hd, y, hy, he⟩ := hseqW n
    rw [mem_preimage, he]
    exact hUV d (hn₂ (hv.antitone ((le_max_right n₁ n₂).trans hn) (interior_subset hd)))
      y (hn₁ (hu.antitone ((le_max_left n₁ n₂).trans hn) (interior_subset hy.1)))
  · by_cases hqp : q = p₁
    · subst q
      -- At the loose port `p₁`, some copy already captures `p₁` in the closure of its trace.
      have hex : ∃ b : B, p₁.point.val ∈ closure (copy B p₀ p₁ true b ⁻¹' A) := by
        by_contra! hall
        let D := (P \ {p₁.point.val})ᶜ
        have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
        have hDp : p₁.point.val ∈ D := fun h ↦ h.2 rfl
        have hDP : D ∩ P ⊆ {p₁.point.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
        let U (b : B) := (closure (copy B p₀ p₁ true b ⁻¹' A))ᶜ ∩ D
        have hUo (b : B) : IsOpen (U b) := isClosed_closure.isOpen_compl.inter hDo
        have hUp (b : B) : p₁.point.val ∈ U b := ⟨hall b, hDp⟩
        have hUP (b : B) : U b ∩ P ⊆ {p₁.point.val} := fun a ⟨ha, haP⟩ ↦ hDP ⟨ha.2, haP⟩
        have hstar : IsOpen (star B p₀ p₁ U) := isOpen_star B p₀ p₁ hUo hUp hUP
        obtain ⟨w, hwS, hwA⟩ := mem_closure_iff.mp hx _ hstar (Or.inl rfl)
        rcases hwS with rfl | ⟨d, y, hy, rfl⟩
        · exact (hall (Classical.arbitrary B)) (subset_closure (by simpa [copy_shared] using hwA))
        · exact hy.1 (subset_closure hwA)
      obtain ⟨b, hb⟩ := hex
      obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hb
      exact ⟨copy B p₀ p₁ true b ∘ u, hu,
        by simpa only [copy_shared] using (continuous_copy B p₀ p₁ true b).tendsto _ |>.comp ht⟩
    · -- First countable at any non-loose shared port `q ≠ p₁`
      let D := (P \ {q.point.val})ᶜ
      have hDo : IsOpen D := (hP _ sdiff_subset).isOpen_compl
      have hDq : q.point.val ∈ D := fun h ↦ h.2 rfl
      have hDP : D ∩ P ⊆ {q.point.val} := fun a ⟨haD, haP⟩ ↦ by_contra fun hne ↦ haD ⟨haP, hne⟩
      obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 q.point.val)
      let W (n : ℕ) := tube B p₀ p₁ true q (interior (u n) ∩ D)
      have hWo (n : ℕ) : IsOpen (W n) :=
        isOpen_tube B p₀ p₁ true q (isOpen_interior.inter hDo)
          ⟨mem_interior_iff_mem_nhds.mpr (hu.mem n), hDq⟩
          (fun z ⟨hz, hzP⟩ ↦ hDP ⟨hz.2, hzP⟩)
      have hex (n : ℕ) : (W n ∩ A).Nonempty := mem_closure_iff.mp hx (W n) (hWo n) (Or.inl rfl)
      choose seq hseqW hseqA using hex
      refine ⟨seq, hseqA, ?_⟩
      rw [tendsto_nhds]
      intro O hOo hqO
      rcases hOo.2.2 q hqO with ⟨_, heq⟩ | ⟨U₀, hU₀, hq₀, hU⟩
      · exact (hqp heq).elim
      · obtain ⟨N, hN⟩ := hu.mem_iff.mp (hU₀.mem_nhds hq₀)
        filter_upwards [eventually_ge_atTop N] with n hn
        rcases hseqW n with he | ⟨d, y, hy, he⟩
        · rw [mem_preimage, he]
          exact hqO
        · rw [mem_preimage, he]
          exact hU d y (hN (hu.antitone hn (interior_subset hy.1)))
  · -- First countable at nonport `copy b y`
    let g : ↥(Pᶜ : Set Y) → Space B p₀ p₁ true := copy B p₀ p₁ true b ∘ Subtype.val
    have hg : IsOpenEmbedding g := by
      refine ⟨(embedding_copy B p₀ p₁ true b).comp IsEmbedding.subtypeVal, ?_⟩
      have hr : range g = copy B p₀ p₁ true b '' Pᶜ := by ext w; simp only [range_comp,
          Subtype.range_coe_subtype, mem_compl_iff, mem_image, mem_ofPred_eq, g]
      rw [hr]
      exact open_copy B p₀ p₁ true b (hP P Subset.rfl).isOpen_compl (fun _ h ↦ h)
    have hmem : (⟨y, hyP⟩ : ↥Pᶜ) ∈ closure (g ⁻¹' A) := by
      rw [hg.isInducing.closure_eq_preimage_closure_image, mem_preimage]
      refine mem_closure_iff.mpr fun O hO hyO ↦ ?_
      have ho' : IsOpen (O ∩ range g) := hO.inter hg.isOpen_range
      obtain ⟨w, ⟨hwO, ⟨z, rfl⟩⟩, hwA⟩ := mem_closure_iff.mp hx _ ho' ⟨hyO, ⟨⟨y, hyP⟩, rfl⟩⟩
      exact ⟨g z, hwO, ⟨z, hwA, rfl⟩⟩
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hmem
    exact ⟨g ∘ u, hu, (hg.continuous.tendsto ⟨y, hyP⟩).comp ht⟩

theorem notFirst_loose [Infinite B] [T1Space Y] [RegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s)
    (meet : ∀ V : Set Y, IsOpen V → p₁.point.val ∈ V → ∃ y ∈ V, y ∉ P) :
    ¬FirstCountableTopology (Space B p₀ p₁ true) := by
  intro _
  obtain ⟨D₁, hD₁o, hp₁D, hD₁cl⟩ :
      ∃ D₁ : Set Y, IsOpen D₁ ∧ p₁.point.val ∈ D₁ ∧ closure D₁ ⊆ (P \ {p₁.point.val})ᶜ := by
    have hmem : (P \ {p₁.point.val})ᶜ ∈ 𝓝 p₁.point.val :=
      (hP _ sdiff_subset).isOpen_compl.mem_nhds (fun h ↦ h.2 rfl)
    obtain ⟨K, hKn, hKc, hKS⟩ := exists_mem_nhds_isClosed_subset hmem
    obtain ⟨D₁, hD₁K, hD₁o, hp₁D⟩ := mem_nhds_iff.mp hKn
    exact ⟨D₁, hD₁o, hp₁D, (closure_minimal hD₁K hKc).trans hKS⟩
  obtain ⟨V, hV⟩ := Filter.exists_antitone_basis (𝓝 (shared B p₀ p₁ true p₁))
  let d := Infinite.natEmbedding B
  have step (n : ℕ) :
      ∃ y ∈ (copy B p₀ p₁ true (d n) ⁻¹' interior (V n)) ∩ D₁, y ∉ P := by
    apply meet _ ((isOpen_interior.preimage (continuous_copy B p₀ p₁ true (d n))).inter hD₁o)
    exact ⟨by rw [mem_preimage, copy_shared]; exact mem_interior_iff_mem_nhds.mpr (hV.mem n), hp₁D⟩
  choose y hy hp using step
  let f (n : ℕ) := copy B p₀ p₁ true (d n) (y n)
  have hc : IsClosed (range f) := by
    rw [← isOpen_compl_iff]
    refine ⟨fun b ↦ ?_, fun b _ ↦ ?_, fun q _ ↦ ?_⟩
    · have hsub : (copy B p₀ p₁ true b ⁻¹' range f).Subsingleton := by
        rintro u ⟨i, hi⟩ v ⟨j, hj⟩
        obtain ⟨ei, rfl⟩ := sameCopy B p₀ p₁ true hi (hp i)
        obtain ⟨ej, rfl⟩ := sameCopy B p₀ p₁ true hj (hp j)
        rw [d.injective (ei.trans ej.symm)]
      rw [preimage_compl]
      exact hsub.isClosed.isOpen_compl
    · refine ⟨(closure D₁)ᶜ, univ, isClosed_closure.isOpen_compl, isOpen_univ,
        fun h ↦ hD₁cl h ⟨p₀.property, fun e ↦ p₁.ne (Subtype.ext e.symm)⟩, trivial,
        fun e _ z hz hmem ↦ ?_⟩
      obtain ⟨n, hn⟩ := hmem
      have hzn : z = y n := by simpa [f] using congrArg (project B p₀ p₁ true) hn.symm
      exact hz (hzn ▸ subset_closure (hy n).2)
    · by_cases hqp : q = p₁
      · exact Or.inl ⟨rfl, hqp⟩
      · refine Or.inr ⟨(closure D₁)ᶜ, isClosed_closure.isOpen_compl,
          fun h ↦ hD₁cl h ⟨q.point.property, fun e ↦ hqp (other_ext (Subtype.ext e))⟩,
          fun e z hz hmem ↦ ?_⟩
        obtain ⟨n, hn⟩ := hmem
        have hzn : z = y n := by simpa [f] using congrArg (project B p₀ p₁ true) hn.symm
        exact hz (hzn ▸ subset_closure (hy n).2)
  have hn : shared B p₀ p₁ true p₁ ∉ range f := by
    rintro ⟨n, he⟩
    rw [← copy_shared B p₀ p₁ true (d n) p₁] at he
    exact hp n ((injective_copy B p₀ p₁ true (d n) he).symm ▸ p₁.point.property)
  obtain ⟨n, hs⟩ := hV.mem_iff.mp (hc.isOpen_compl.mem_nhds hn)
  exact hs (interior_subset (hy n).1) (mem_range_self n)

/-! ### Separation and paracompactness -/

private theorem discrete_port_expansion [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) :
    ∃ D : P → Set Y, (∀ p, IsOpen (D p)) ∧ (∀ p, p.val ∈ D p) ∧ IsDiscreteFamily D := by
  let := collectionwiseNormalSpace_of_paracompactSpace (X := Y)
  let H (p : P) := ({p.val} : Set Y)
  have hd : IsDiscreteFamily H := by
    apply isDiscreteFamily_of_pairwiseDisjoint_of_isClosed_biUnion
    · exact fun _ _ h ↦ disjoint_singleton.mpr (mt Subtype.ext h)
    intro J
    apply hP
    rintro y hy
    obtain ⟨i, _, rfl⟩ := mem_iUnion₂.mp hy
    exact i.property
  obtain ⟨D, hd₁, hd₂, _, hd₃⟩ := CollectionwiseNormalSpace.discrete_open_expansion H
    (fun _ ↦ univ) (fun _ ↦ isClosed_singleton) hd (fun _ ↦ isOpen_univ)
    (fun _ ↦ subset_univ _)
  exact ⟨D, hd₁, fun p ↦ hd₂ p rfl, hd₃⟩

private theorem shrink_port_expansion [ParacompactSpace Y] [T2Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) :
    ∃ E : P → Set Y,
      (∀ p, IsOpen (E p)) ∧ (∀ p, p.val ∈ E p) ∧
      (∀ p, closure (E p) ∩ P ⊆ {p.val}) ∧
      IsDiscreteFamily (fun p ↦ closure (E p)) := by
  let := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
  obtain ⟨D, hDo, hpD, hDdisc⟩ := discrete_port_expansion (P := P) hP
  have step (p : P) : ∃ E : Set Y, IsOpen E ∧ p.val ∈ E ∧ closure E ⊆ D p := by
    obtain ⟨K, hKn, hKc, hKD⟩ := exists_mem_nhds_isClosed_subset ((hDo p).mem_nhds (hpD p))
    obtain ⟨E, hEK, hEo, hpE⟩ := mem_nhds_iff.mp hKn
    exact ⟨E, hEo, hpE, (closure_minimal hEK hKc).trans hKD⟩
  choose E hEo hpE hEcl using step
  refine ⟨E, hEo, hpE, fun p z ⟨hzE, hzP⟩ ↦ ?_, ?_⟩
  · by_contra hne
    have hdisj := hDdisc.pairwiseDisjoint
      (show p ≠ ⟨z, hzP⟩ from fun h ↦ hne (congrArg Subtype.val h).symm)
    exact disjoint_left.mp hdisj (hEcl p hzE) (hpD ⟨z, hzP⟩)
  · intro y
    obtain ⟨U, hUo, hyU, hU⟩ := hDdisc y
    exact ⟨U, hUo, hyU, fun p q ⟨a, haU, haE⟩ ⟨b, hbU, hbE⟩ ↦
      hU p q ⟨a, haU, hEcl p haE⟩ ⟨b, hbU, hEcl q hbE⟩⟩

private theorem regular_shrink {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {x : X} {U : Set X} (hU : IsOpen U) (hx : x ∈ U) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  obtain ⟨K, hKn, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hx)
  obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.mp hKn
  exact ⟨V, hVo, hxV, (closure_minimal hVK hKc).trans hKU⟩

private theorem paracompactSpace_port_step [RegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E : P → Set Y}
    (hEo : ∀ p, IsOpen (E p)) (hpE : ∀ p, p.val ∈ E p)
    (hEclP : ∀ p, closure (E p) ∩ P ⊆ {p.val})
    {α : Type*} {u : α → Set (Space B p₀ p₁ loose)}
    (hu : ∀ i, IsOpen (u i)) (hcov : ⋃ i, u i = univ) (q : Other p₀) :
    ∃ i : α, ∃ H H' : Set (Space B p₀ p₁ loose),
      IsOpen H ∧ IsOpen H' ∧ shared B p₀ p₁ loose q ∈ H' ∧
      closure H' ⊆ H ∧ H ⊆ u i ∧ H ⊆ project B p₀ p₁ loose ⁻¹' E q.point := by
  classical
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov (shared B p₀ p₁ loose q)
  rcases (hu i).2.2 q hi with ⟨hlo, hqp⟩ | ⟨U, hUo, hqU, hU⟩
  · cases hlo
    subst q
    have hcopy (b : B) :
        ∃ O O' : Set Y, IsOpen O ∧ IsOpen O' ∧ p₁.point.val ∈ O' ∧
          closure O' ⊆ O ∧ O ⊆ E p₁.point ∧ copy B p₀ p₁ true b '' O ⊆ u i := by
      have hmem : p₁.point.val ∈ (copy B p₀ p₁ true b ⁻¹' u i) ∩ E p₁.point :=
        ⟨by simpa only [mem_preimage, copy_shared] using hi, hpE p₁.point⟩
      have hopen : IsOpen ((copy B p₀ p₁ true b ⁻¹' u i) ∩ E p₁.point) :=
        ((hu i).1 b).inter (hEo p₁.point)
      obtain ⟨O', hO'o, hpO', hO'cl⟩ := regular_shrink hopen hmem
      exact ⟨(copy B p₀ p₁ true b ⁻¹' u i) ∩ E p₁.point, O', hopen, hO'o, hpO', hO'cl,
        inter_subset_right, image_subset_iff.mpr inter_subset_left⟩
    choose Ob Ob' hObo hOb'o hpOb' hOb'cl hObE hOb_sub using hcopy
    refine ⟨i, star B p₀ p₁ Ob, star B p₀ p₁ Ob',
      isOpen_star B p₀ p₁ hObo (fun b ↦ hOb'cl b (subset_closure (hpOb' b)))
        (fun b z ⟨hz, hzP⟩ ↦ hEP p₁.point ⟨hObE b hz, hzP⟩),
      isOpen_star B p₀ p₁ hOb'o hpOb'
        (fun b z ⟨hz, hzP⟩ ↦ hEP p₁.point ⟨hObE b (hOb'cl b (subset_closure hz)), hzP⟩),
      Or.inl rfl, ?_, ?_, ?_⟩
    · intro x hx
      rcases cases_point B p₀ p₁ true x with ⟨b, rfl⟩ | ⟨r, rfl⟩ | ⟨b, y, hyP, rfl⟩
      · exfalso
        have hmem : base B p₀ p₁ true b ∈
            project B p₀ p₁ true ⁻¹' (closure (E p₁.point))ᶜ := by
          simp only [mem_preimage, project_base, mem_compl_iff]
          exact fun h ↦ p₁.ne (Subtype.ext (hEclP p₁.point ⟨h, p₀.property⟩).symm)
        obtain ⟨w, hwO, hwS⟩ := mem_closure_iff.mp hx _
          (isClosed_closure.isOpen_compl.preimage (continuous_project B p₀ p₁ true)) hmem
        rcases hwS with rfl | ⟨d, z, hz, rfl⟩
        · exact hwO (by simpa using subset_closure (hpE p₁.point))
        · exact hwO (by simpa using subset_closure (hObE d (hOb'cl d (subset_closure hz))))
      · by_cases hrp : r = p₁
        · exact hrp ▸ Or.inl rfl
        · exfalso
          have hmem : shared B p₀ p₁ true r ∈
              project B p₀ p₁ true ⁻¹' (closure (E p₁.point))ᶜ := by
            simp only [mem_preimage, project_shared, mem_compl_iff]
            exact fun h ↦ hrp (other_ext (Subtype.ext (hEclP p₁.point ⟨h, r.point.property⟩)))
          obtain ⟨w, hwO, hwS⟩ := mem_closure_iff.mp hx _
            (isClosed_closure.isOpen_compl.preimage (continuous_project B p₀ p₁ true)) hmem
          rcases hwS with rfl | ⟨d, z, hz, rfl⟩
          · exact hwO (by simpa using subset_closure (hpE p₁.point))
          · exact hwO (by simpa using subset_closure (hObE d (hOb'cl d (subset_closure hz))))
      · have hy : y ∈ closure (Ob' b) := by
          rw [mem_closure_iff]
          intro O hOo hyO
          have ho := open_copy B p₀ p₁ true b
            (hOo.inter (hP P Subset.rfl).isOpen_compl) (fun _ h ↦ h.2)
          obtain ⟨w, ⟨z, ⟨hzO, hzP⟩, rfl⟩, hwS⟩ :=
            mem_closure_iff.mp hx _ ho ⟨y, ⟨hyO, hyP⟩, rfl⟩
          rcases hwS with he | ⟨d, a, ha, he⟩
          · exact (hzP (((copy_eq_shared_iff B p₀ p₁ true).mp he).symm ▸
              p₁.point.property)).elim
          · obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ true he hzP
            exact ⟨z, hzO, ha⟩
        exact Or.inr ⟨b, y, hOb'cl b hy, rfl⟩
    · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
      · exact hi
      · exact hOb_sub d ⟨y, hy, rfl⟩
    · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
      · simpa only [mem_preimage, project_shared] using hpE p₁.point
      · simpa only [mem_preimage, project_copy] using hObE d hy
  · obtain ⟨O', hO'o, hqO', hO'cl⟩ := regular_shrink (hUo.inter (hEo q.point)) ⟨hqU, hpE q.point⟩
    let H := tube B p₀ p₁ loose q (U ∩ E q.point)
    let H' := tube B p₀ p₁ loose q O'
    refine ⟨i, H, H',
      isOpen_tube B p₀ p₁ loose q (hUo.inter (hEo q.point)) ⟨hqU, hpE q.point⟩
        (fun z ⟨hz, hzP⟩ ↦ hEP q.point ⟨hz.2, hzP⟩),
      isOpen_tube B p₀ p₁ loose q hO'o hqO'
        (fun z ⟨hz, hzP⟩ ↦ hEP q.point ⟨(hO'cl (subset_closure hz)).2, hzP⟩),
      Or.inl rfl, ?_, ?_, ?_⟩
    · intro x hx
      have hsub : H' ⊆ project B p₀ p₁ loose ⁻¹' closure O' :=
        (tube_subset_preimage_project B p₀ p₁ loose q hqO').trans (preimage_mono subset_closure)
      have hxcl : project B p₀ p₁ loose x ∈ closure O' :=
        (isClosed_closure.preimage
          (continuous_project B p₀ p₁ loose)).closure_subset_iff.mpr hsub hx
      have hxy := hO'cl hxcl
      rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨r, rfl⟩ | ⟨b, y, _, rfl⟩
      · simp only [project_base] at hxy
        exact (q.ne (Subtype.ext (hEP q.point ⟨hxy.2, p₀.property⟩).symm)).elim
      · simp only [project_shared] at hxy
        have hrq : r = q := other_ext (Subtype.ext (hEP q.point ⟨hxy.2, r.point.property⟩))
        exact hrq ▸ Or.inl rfl
      · simp only [project_copy] at hxy
        exact Or.inr ⟨b, y, hxy, rfl⟩
    · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
      · exact hi
      · exact hU d y hy.1
    · exact (tube_subset_preimage_project B p₀ p₁ loose q (U := U ∩ E q.point)
        ⟨hqU, hpE q.point⟩).trans (preimage_mono inter_subset_right)

theorem paracompactSpace [ParacompactSpace Y] [T2Space Y]
    [ParacompactSpace B] [T2Space B] (hP : ∀ s ⊆ P, IsClosed s) :
    ParacompactSpace (Space B p₀ p₁ loose) := by
  classical
  let := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
  let := normalSpace_of_paracompactSpace_of_t2Space (X := B)
  obtain ⟨E, hEo, hpE, hEclP, hEdisc⟩ := shrink_port_expansion (P := P) hP
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  constructor
  intro α u hu hcov
  -- Step 1: Cover `base '' B` with a locally finite family of collars and a shrunken subcover
  have hb_step (b : B) :
      ∃ i : α, ∃ U : Set Y, ∃ V : Set B,
        IsOpen U ∧ IsOpen V ∧ p₀.val ∈ U ∧ b ∈ V ∧ U ⊆ E p₀ ∧
        collar B p₀ p₁ loose U V ⊆ u i := by
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov (base B p₀ p₁ loose b)
    obtain ⟨U, V, hUo, hVo, hp₀U, hbV, hUV⟩ := (hu i).2.1 b hi
    refine ⟨i, U ∩ E p₀, V, hUo.inter (hEo p₀), hVo, ⟨hp₀U, hpE p₀⟩, hbV, inter_subset_right, ?_⟩
    rintro _ ⟨d, hd, y, hy, rfl⟩
    exact hUV d hd y hy.1
  choose ib Ub Vb hUb_o hVb_o hpUb hbVb hUbE hUb_sub using hb_step
  obtain ⟨β, W, hWo, hWcov, hWlf, hWref⟩ :=
    ParacompactSpace.locallyFinite_refinement B Vb hVb_o
      (iUnion_eq_univ_iff.mpr fun b ↦ ⟨b, hbVb b⟩)
  choose jOf hjOf using hWref
  obtain ⟨W', hW'cov, hW'o, hW'cl⟩ :=
    exists_iUnion_eq_closure_subset hWo hWlf.point_finite hWcov
  have hU_shrink (j : β) :
      ∃ U' : Set Y, IsOpen U' ∧ p₀.val ∈ U' ∧ closure U' ⊆ Ub (jOf j) :=
    regular_shrink (hUb_o (jOf j)) (hpUb (jOf j))
  choose U' hU'o hpU' hU'cl using hU_shrink
  let G (j : β) : Set (Space B p₀ p₁ loose) := collar B p₀ p₁ loose (Ub (jOf j)) (W j)
  let G' (j : β) : Set (Space B p₀ p₁ loose) := collar B p₀ p₁ loose (U' j) (W' j)
  have hGo (j : β) : IsOpen (G j) :=
    isOpen_collar B p₀ p₁ loose (hUb_o (jOf j)) (hWo j)
      (fun z ⟨hz, hzP⟩ ↦ hEP p₀ ⟨hUbE (jOf j) hz, hzP⟩)
  have hG'o (j : β) : IsOpen (G' j) :=
    isOpen_collar B p₀ p₁ loose (hU'o j) (hW'o j)
      (fun z ⟨hz, hzP⟩ ↦ hEP p₀ ⟨hUbE (jOf j) (hU'cl j (subset_closure hz)), hzP⟩)
  have hG_sub (j : β) : G j ⊆ u (ib (jOf j)) := by
    rintro _ ⟨d, hd, y, hy, rfl⟩
    exact hUb_sub (jOf j) ⟨d, hjOf j hd, y, hy, rfl⟩
  have hG'cl (j : β) : closure (G' j) ⊆ G j := by
    have hsub := closure_collar_subset B p₀ p₁ loose
      (U := U' j) (V := W' j)
      (fun z ⟨hz, hzP⟩ ↦ hEclP p₀ ⟨subset_closure (hUbE (jOf j) (hU'cl j hz)), hzP⟩) hP
    refine hsub.trans ?_
    rintro _ ⟨d, hd, y, hy, rfl⟩
    exact ⟨d, hW'cl j hd, y, hU'cl j hy, rfl⟩
  have hGlf : LocallyFinite G := by
    intro x
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · obtain ⟨s, hs, hfin⟩ := hWlf b
      obtain ⟨V, hVs, hVo, hbV⟩ := mem_nhds_iff.mp hs
      refine ⟨collar B p₀ p₁ loose (E p₀) V,
        (isOpen_collar B p₀ p₁ loose (hEo p₀) hVo (hEP p₀)).mem_nhds
          ⟨b, hbV, p₀.val, hpE p₀, (copy_base _ _ _ _ _).symm⟩,
        hfin.subset ?_⟩
      rintro j ⟨w, ⟨d, hdW, y, hyU, rfl⟩, hwC⟩
      have hdV := ((mem_collar_iff B p₀ p₁ loose (hEP p₀)).mp hwC).1
      exact ⟨d, hdW, hVs hdV⟩
    · have ht := isOpen_tube B p₀ p₁ loose q (hEo q.point) (hpE q.point) (hEP q.point)
      refine ⟨tube B p₀ p₁ loose q (E q.point), ht.mem_nhds (Or.inl rfl),
        finite_empty.subset ?_⟩
      rintro j ⟨w, ⟨d, _, y, hyU, rfl⟩, hwT⟩
      have hyEq : y ∈ E q.point := by
        have := tube_subset_preimage_project B p₀ p₁ loose q (hpE q.point) hwT
        simpa only [mem_preimage, project_copy] using this
      have hdisj : Disjoint (E p₀) (E q.point) :=
        (hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono subset_closure subset_closure
      exact disjoint_left.mp hdisj (hUbE (jOf j) hyU) hyEq
    · obtain ⟨s, hs, hfin⟩ := hWlf b
      have ho := open_copy B p₀ p₁ loose b (hP P Subset.rfl).isOpen_compl (fun _ h ↦ h)
      refine ⟨copy B p₀ p₁ loose b '' Pᶜ, ho.mem_nhds ⟨y, hyP, rfl⟩, hfin.subset ?_⟩
      rintro j ⟨w, ⟨d, hdW, z, hzU, rfl⟩, ⟨a, haP, he⟩⟩
      obtain ⟨rfl, _⟩ := sameCopy B p₀ p₁ loose he haP
      exact ⟨b, hdW, mem_of_mem_nhds hs⟩
  -- Step 2: Cover each shared port `q : Other p₀` with a discrete family `Hq` and shrunken `Hq'`
  have hq_step (q : Other p₀) :=
    paracompactSpace_port_step B p₀ p₁ loose hP hEo hpE hEclP hu hcov q
  choose iq Hq Hq' hHqo hHq'o hqHq' hHq'cl hHq_sub hHqE using hq_step
  have hHlf : LocallyFinite Hq := by
    intro x
    obtain ⟨U, hUo, hxU, hU⟩ := hEdisc (project B p₀ p₁ loose x)
    refine ⟨project B p₀ p₁ loose ⁻¹' U,
      (hUo.preimage (continuous_project B p₀ p₁ loose)).mem_nhds hxU, ?_⟩
    apply Set.Subsingleton.finite
    intro q₁ hq₁ q₂ hq₂
    obtain ⟨w₁, hw₁H, hw₁U⟩ := hq₁
    obtain ⟨w₂, hw₂H, hw₂U⟩ := hq₂
    have heq := hU q₁.point q₂.point
      ⟨project B p₀ p₁ loose w₁, hw₁U, subset_closure (hHqE q₁ hw₁H)⟩
      ⟨project B p₀ p₁ loose w₂, hw₂U, subset_closure (hHqE q₂ hw₂H)⟩
    exact other_ext heq
  -- Step 3: Cover the complement of `A₀` on each open slice `copy b '' Pᶜ`
  let A₀ : Set (Space B p₀ p₁ loose) := (⋃ j, G' j) ∪ (⋃ q, Hq' q)
  have hA₀_open : IsOpen A₀ := (isOpen_iUnion hG'o).union (isOpen_iUnion hHq'o)
  have hG'lf : LocallyFinite G' := hGlf.subset fun j ↦ subset_closure.trans (hG'cl j)
  have hHq'lf : LocallyFinite Hq' := hHlf.subset fun q ↦ subset_closure.trans (hHq'cl q)
  have hclA₀ : closure A₀ ⊆ (⋃ j, G j) ∪ (⋃ q, Hq q) := by
    rw [closure_union, hG'lf.closure_iUnion, hHq'lf.closure_iUnion]
    exact union_subset_union (iUnion_mono hG'cl) (iUnion_mono hHq'cl)
  have hslice (b : B) :=
    precise_refinement (fun i ↦ copy B p₀ p₁ loose b ⁻¹' u i)
      (fun i ↦ (hu i).1 b) (by rw [← preimage_iUnion, hcov, preimage_univ])
  choose w hwo hwcov hwlf hwsub using hslice
  let D (b : B) (i : α) : Set Y := w b i \ copy B p₀ p₁ loose b ⁻¹' closure A₀
  have hDo (b : B) (i : α) : IsOpen (D b i) :=
    (hwo b i).sdiff (isClosed_closure.preimage (continuous_copy B p₀ p₁ loose b))
  have hDP (b : B) (i : α) (y : Y) (hy : y ∈ D b i) : y ∉ P := by
    intro hyP
    apply hy.2
    apply subset_closure
    by_cases hy0 : y = p₀.val
    · subst hy0
      rw [copy_base]
      obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hW'cov b
      exact Or.inl (mem_iUnion.mpr ⟨j, b, hj, p₀.val, hpU' j, (copy_base _ _ _ _ _).symm⟩)
    · let q : Other p₀ := ⟨⟨y, hyP⟩, fun h ↦ hy0 (congrArg Subtype.val h)⟩
      rw [show copy B p₀ p₁ loose b y = shared B p₀ p₁ loose q from copy_shared _ _ _ _ b q]
      exact Or.inr (mem_iUnion.mpr ⟨q, hqHq' q⟩)
  let R (i : α) : Set (Space B p₀ p₁ loose) := ⋃ b, copy B p₀ p₁ loose b '' D b i
  have hRo (i : α) : IsOpen (R i) :=
    isOpen_iUnion fun b ↦ open_copy B p₀ p₁ loose b (hDo b i) (hDP b i)
  have hRlf : LocallyFinite R := by
    intro x
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
    · have hxA : base B p₀ p₁ loose b ∈ A₀ := by
        obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hW'cov b
        exact Or.inl (mem_iUnion.mpr ⟨j, b, hj, p₀.val, hpU' j, (copy_base _ _ _ _ _).symm⟩)
      refine ⟨A₀, hA₀_open.mem_nhds hxA, finite_empty.subset ?_⟩
      rintro i ⟨z, hzR, hzA⟩
      obtain ⟨d, a, haD, rfl⟩ := mem_iUnion.mp hzR
      exact haD.2 (subset_closure hzA)
    · have hxA : shared B p₀ p₁ loose q ∈ A₀ := Or.inr (mem_iUnion.mpr ⟨q, hqHq' q⟩)
      refine ⟨A₀, hA₀_open.mem_nhds hxA, finite_empty.subset ?_⟩
      rintro i ⟨z, hzR, hzA⟩
      obtain ⟨d, a, haD, rfl⟩ := mem_iUnion.mp hzR
      exact haD.2 (subset_closure hzA)
    · obtain ⟨s, hs, hfin⟩ := hwlf b y
      obtain ⟨O, hOs, hOo, hyO⟩ := mem_nhds_iff.mp hs
      have ho := open_copy B p₀ p₁ loose b (hOo.sdiff (hP P Subset.rfl)) (fun _ h ↦ h.2)
      refine ⟨_, ho.mem_nhds ⟨y, ⟨hyO, hyP⟩, rfl⟩, hfin.subset ?_⟩
      rintro i ⟨z, hzR, a, ⟨haO, haP⟩, rfl⟩
      obtain ⟨d, c, hcD, he⟩ := mem_iUnion.mp hzR
      obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he.symm haP
      exact ⟨a, hcD.1, hOs haO⟩
  -- Combine the three locally finite open families `G`, `Hq`, and `R`
  let ι := β ⊕ Other p₀ ⊕ α
  let F : ι → Set (Space B p₀ p₁ loose)
    | .inl j => G j
    | .inr (.inl q) => Hq q
    | .inr (.inr i) => R i
  refine ⟨ι, F, ?_, ?_, ?_, ?_⟩
  · rintro (j | q | i)
    · exact hGo j
    · exact hHqo q
    · exact hRo i
  · apply iUnion_eq_univ_iff.mpr
    intro x
    by_cases hx : x ∈ closure A₀
    · rcases hclA₀ hx with hxG | hxH
      · obtain ⟨j, hj⟩ := mem_iUnion.mp hxG
        exact ⟨.inl j, hj⟩
      · obtain ⟨q, hq⟩ := mem_iUnion.mp hxH
        exact ⟨.inr (.inl q), hq⟩
    · rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, _, rfl⟩
      · obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hW'cov b
        exact (hx (subset_closure (Or.inl (mem_iUnion.mpr
          ⟨j, b, hj, p₀.val, hpU' j, (copy_base _ _ _ _ _).symm⟩)))).elim
      · exact (hx (subset_closure (Or.inr (mem_iUnion.mpr ⟨q, hqHq' q⟩)))).elim
      · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp (hwcov b) y
        exact ⟨.inr (.inr i), mem_iUnion.mpr ⟨b, y, ⟨hi, hx⟩, rfl⟩⟩
  · intro x
    obtain ⟨s₁, hs₁, hf₁⟩ := hGlf x
    obtain ⟨s₂, hs₂, hf₂⟩ := hHlf x
    obtain ⟨s₃, hs₃, hf₃⟩ := hRlf x
    refine ⟨s₁ ∩ s₂ ∩ s₃, inter_mem (inter_mem hs₁ hs₂) hs₃, ?_⟩
    have hsub : {k : ι | (F k ∩ (s₁ ∩ s₂ ∩ s₃)).Nonempty} ⊆
        (Sum.inl '' {j | (G j ∩ s₁).Nonempty}) ∪
        ((Sum.inr ∘ Sum.inl) '' {q | (Hq q ∩ s₂).Nonempty}) ∪
        ((Sum.inr ∘ Sum.inr) '' {i | (R i ∩ s₃).Nonempty}) := by
      rintro (j | q | i) ⟨z, hzF, ⟨hz₁, hz₂⟩, hz₃⟩
      · exact Or.inl (Or.inl ⟨j, ⟨z, hzF, hz₁⟩, rfl⟩)
      · exact Or.inl (Or.inr ⟨q, ⟨z, hzF, hz₂⟩, rfl⟩)
      · exact Or.inr ⟨i, ⟨z, hzF, hz₃⟩, rfl⟩
    exact (((hf₁.image _).union (hf₂.image _)).union (hf₃.image _)).subset hsub
  · rintro (j | q | i)
    · exact ⟨ib (jOf j), hG_sub j⟩
    · exact ⟨iq q, hHq_sub q⟩
    · exact ⟨i, iUnion_subset fun b ↦ image_subset_iff.mpr (sdiff_subset.trans (hwsub b i))⟩

theorem normalSpace [ParacompactSpace Y] [T2Space Y]
    [ParacompactSpace B] [T2Space B] (hP : ∀ s ⊆ P, IsClosed s) :
    NormalSpace (Space B p₀ p₁ loose) := by
  let := t2Space B p₀ p₁ loose hP
  let := paracompactSpace B p₀ p₁ loose hP
  exact normalSpace_of_paracompactSpace_of_t2Space

private theorem completelyNormal_collar_sep [T1Space Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E : P → Set Y}
    (hEo : ∀ p, IsOpen (E p)) (hpE : ∀ p, p.val ∈ E p)
    (hEclP : ∀ p, closure (E p) ∩ P ⊆ {p.val})
    (hEdisc : IsDiscreteFamily fun p ↦ closure (E p))
    {U₀ : ℕ → Set Y} (hU₀o : ∀ n, IsOpen (U₀ n)) (hpU₀ : ∀ n, p₀.val ∈ U₀ n)
    (hU₀E : ∀ n, U₀ n ⊆ E p₀) (hU₀cl : ∀ n, closure (U₀ (n + 1)) ⊆ U₀ n)
    (hU₀bas : (𝓝 p₀.val).HasBasis (fun _ ↦ True) U₀)
    {H K : Set (Space B p₀ p₁ loose)}
    (hHK : Disjoint (closure H) K) (hKH : Disjoint H (closure K))
    {VH VK : Set B} (hVHo : IsOpen VH) (hVKo : IsOpen VK)
    (hH₀VH : base B p₀ p₁ loose ⁻¹' H ⊆ VH) (hK₀VK : base B p₀ p₁ loose ⁻¹' K ⊆ VK)
    (hVHVK : Disjoint VH VK) :
    ∃ GH GK : Set (Space B p₀ p₁ loose),
      IsOpen GH ∧ IsOpen GK ∧
      GH ⊆ project B p₀ p₁ loose ⁻¹' E p₀ ∧
      GK ⊆ project B p₀ p₁ loose ⁻¹' E p₀ ∧
      (∀ b, base B p₀ p₁ loose b ∈ H → base B p₀ p₁ loose b ∈ GH) ∧
      (∀ c, base B p₀ p₁ loose c ∈ K → base B p₀ p₁ loose c ∈ GK) ∧
      Disjoint GH GK ∧ Disjoint (closure GH) K ∧ Disjoint H (closure GK) := by
  classical
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  have hU₀anti : Antitone U₀ := nested_antitone hU₀cl
  have hU₀inter : ⋂ n, U₀ n = {p₀.val} := nested_iInter_eq_singleton hpU₀ hU₀bas
  have hH_col (b : ↥(base B p₀ p₁ loose ⁻¹' H)) :
      ∃ n : ℕ, ∃ W : Set B, IsOpen W ∧ b.val ∈ W ∧ W ⊆ VH ∧
        Disjoint (collar B p₀ p₁ loose (U₀ n) W) K := by
    have hbnot : base B p₀ p₁ loose b.val ∉ closure K := disjoint_left.mp hKH b.property
    have hKc_open : IsOpen (closure K)ᶜ := isClosed_closure.isOpen_compl
    obtain ⟨U, W, hUo, hWo, hpU, hbW, hUW⟩ := hKc_open.2.1 b.val hbnot
    obtain ⟨n, _, hn⟩ := hU₀bas.mem_iff.mp (hUo.mem_nhds hpU)
    refine ⟨n, W ∩ VH, hWo.inter hVHo, ⟨hbW, hH₀VH b.property⟩, inter_subset_right, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨d, hd, y, hy, rfl⟩ hxK
    exact hUW d hd.1 y (hn hy) (subset_closure hxK)
  have hK_col (c : ↥(base B p₀ p₁ loose ⁻¹' K)) :
      ∃ m : ℕ, ∃ Z : Set B, IsOpen Z ∧ c.val ∈ Z ∧ Z ⊆ VK ∧
        Disjoint (collar B p₀ p₁ loose (U₀ m) Z) H := by
    have hcnot : base B p₀ p₁ loose c.val ∉ closure H := disjoint_right.mp hHK c.property
    have hHc_open : IsOpen (closure H)ᶜ := isClosed_closure.isOpen_compl
    obtain ⟨U, Z, hUo, hZo, hpU, hcZ, hUZ⟩ := hHc_open.2.1 c.val hcnot
    obtain ⟨m, _, hm⟩ := hU₀bas.mem_iff.mp (hUo.mem_nhds hpU)
    refine ⟨m, Z ∩ VK, hZo.inter hVKo, ⟨hcZ, hK₀VK c.property⟩, inter_subset_right, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨d, hd, y, hy, rfl⟩ hxH
    exact hUZ d hd.1 y (hm hy) (subset_closure hxH)
  choose nH WH hWHo hbWH hWHVH hWHdisj using hH_col
  choose mK ZK hZKo hcZK hZKVK hZKdisj using hK_col
  let GH : Set (Space B p₀ p₁ loose) :=
    ⋃ b : ↥(base B p₀ p₁ loose ⁻¹' H), collar B p₀ p₁ loose (U₀ (nH b + 1)) (WH b)
  let GK : Set (Space B p₀ p₁ loose) :=
    ⋃ c : ↥(base B p₀ p₁ loose ⁻¹' K), collar B p₀ p₁ loose (U₀ (mK c + 1)) (ZK c)
  have hGHE : GH ⊆ project B p₀ p₁ loose ⁻¹' E p₀ := by
    rintro _ hx
    obtain ⟨b, d, _, y, hy, rfl⟩ := mem_iUnion.mp hx
    simpa only [mem_preimage, project_copy] using hU₀E _ hy
  have hGKE : GK ⊆ project B p₀ p₁ loose ⁻¹' E p₀ := by
    rintro _ hx
    obtain ⟨c, d, _, y, hy, rfl⟩ := mem_iUnion.mp hx
    simpa only [mem_preimage, project_copy] using hU₀E _ hy
  refine ⟨GH, GK,
    isOpen_iUnion fun b ↦ isOpen_collar B p₀ p₁ loose (hU₀o _) (hWHo b)
      (fun z ⟨hz, hzP⟩ ↦ hEP p₀ ⟨hU₀E _ hz, hzP⟩),
    isOpen_iUnion fun c ↦ isOpen_collar B p₀ p₁ loose (hU₀o _) (hZKo c)
      (fun z ⟨hz, hzP⟩ ↦ hEP p₀ ⟨hU₀E _ hz, hzP⟩),
    hGHE, hGKE,
    fun b hb ↦ mem_iUnion.mpr
      ⟨⟨b, hb⟩, b, hbWH ⟨b, hb⟩, p₀.val, hpU₀ _, (copy_base _ _ _ _ _).symm⟩,
    fun c hc ↦ mem_iUnion.mpr
      ⟨⟨c, hc⟩, c, hcZK ⟨c, hc⟩, p₀.val, hpU₀ _, (copy_base _ _ _ _ _).symm⟩,
    ?_, ?_, ?_⟩
  · rw [disjoint_left]
    intro x hxH hxK
    obtain ⟨b, d₁, hd₁, y₁, hy₁, rfl⟩ := mem_iUnion.mp hxH
    obtain ⟨c, hxK'⟩ := mem_iUnion.mp hxK
    have hd₁' := ((mem_collar_iff B p₀ p₁ loose
      (fun z ⟨hz, hzP⟩ ↦ hEP p₀ ⟨hU₀E _ hz, hzP⟩)).mp hxK').1
    exact disjoint_left.mp hVHVK (hWHVH b hd₁) (hZKVK c hd₁')
  · rw [disjoint_left]
    intro x hxcl hxK
    rcases cases_point B p₀ p₁ loose x with ⟨c, rfl⟩ | ⟨q, rfl⟩ | ⟨d, y, hyP, rfl⟩
    · have ho := isOpen_collar B p₀ p₁ loose (hEo p₀) hVKo (hEP p₀)
      obtain ⟨w, hwC, hwG⟩ := mem_closure_iff.mp hxcl _ ho
        ⟨c, hK₀VK hxK, p₀.val, hpE p₀, (copy_base _ _ _ _ _).symm⟩
      obtain ⟨b, d, hdW, y, hyU, rfl⟩ := mem_iUnion.mp hwG
      have hdVK := ((mem_collar_iff B p₀ p₁ loose (hEP p₀)).mp hwC).1
      exact disjoint_left.mp hVHVK (hWHVH b hdW) hdVK
    · have ho := isOpen_tube B p₀ p₁ loose q (hEo q.point) (hpE q.point) (hEP q.point)
      obtain ⟨w, hwT, hwG⟩ := mem_closure_iff.mp hxcl _ ho (Or.inl rfl)
      have hdisj :=
        (hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono subset_closure subset_closure
      exact disjoint_left.mp hdisj (hGHE hwG)
        (tube_subset_preimage_project B p₀ p₁ loose q (hpE q.point) hwT)
    · have hex : ∃ k, y ∉ U₀ k := by
        by_contra! hall
        have hy0 : y = p₀.val := by
          have : y ∈ ⋂ k, U₀ k := mem_iInter.mpr hall
          rwa [hU₀inter, mem_singleton_iff] at this
        exact hyP (hy0 ▸ p₀.property)
      let k := Nat.find hex
      have hyk : y ∉ U₀ k := Nat.find_spec hex
      have hycl : y ∉ closure (U₀ (k + 1)) := fun h ↦ hyk (hU₀cl k h)
      have ho := open_copy B p₀ p₁ loose d
        ((isClosed_closure (s := U₀ (k + 1))).isOpen_compl.inter (hP P Subset.rfl).isOpen_compl)
        (fun _ h ↦ h.2)
      obtain ⟨w, ⟨z, ⟨hzcl, hzP⟩, rfl⟩, hwG⟩ :=
        mem_closure_iff.mp hxcl _ ho ⟨y, ⟨hycl, hyP⟩, rfl⟩
      obtain ⟨b, e, heW, a, haU, heq⟩ := mem_iUnion.mp hwG
      obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose heq hzP
      have hkn : k ≤ nH b := by
        by_contra hlt
        have hlt' : nH b < k := Nat.lt_of_not_ge hlt
        have hyn : y ∈ U₀ (nH b) := by_contra fun h ↦ (Nat.find_min hex hlt') h
        exact disjoint_left.mp (hWHdisj b) ⟨d, heW, y, hyn, rfl⟩ hxK
      exact hzcl (subset_closure (hU₀anti (Nat.add_le_add_right hkn 1) haU))
  · rw [disjoint_right]
    intro x hxcl hxH
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨d, y, hyP, rfl⟩
    · have ho := isOpen_collar B p₀ p₁ loose (hEo p₀) hVHo (hEP p₀)
      obtain ⟨w, hwC, hwG⟩ := mem_closure_iff.mp hxcl _ ho
        ⟨b, hH₀VH hxH, p₀.val, hpE p₀, (copy_base _ _ _ _ _).symm⟩
      obtain ⟨c, d, hdZ, y, hyU, rfl⟩ := mem_iUnion.mp hwG
      have hdVH := ((mem_collar_iff B p₀ p₁ loose (hEP p₀)).mp hwC).1
      exact disjoint_left.mp hVHVK hdVH (hZKVK c hdZ)
    · have ho := isOpen_tube B p₀ p₁ loose q (hEo q.point) (hpE q.point) (hEP q.point)
      obtain ⟨w, hwT, hwG⟩ := mem_closure_iff.mp hxcl _ ho (Or.inl rfl)
      have hdisj :=
        (hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono subset_closure subset_closure
      exact disjoint_left.mp hdisj (hGKE hwG)
        (tube_subset_preimage_project B p₀ p₁ loose q (hpE q.point) hwT)
    · have hex : ∃ k, y ∉ U₀ k := by
        by_contra! hall
        have hy0 : y = p₀.val := by
          have : y ∈ ⋂ k, U₀ k := mem_iInter.mpr hall
          rwa [hU₀inter, mem_singleton_iff] at this
        exact hyP (hy0 ▸ p₀.property)
      let k := Nat.find hex
      have hyk : y ∉ U₀ k := Nat.find_spec hex
      have hycl : y ∉ closure (U₀ (k + 1)) := fun h ↦ hyk (hU₀cl k h)
      have ho := open_copy B p₀ p₁ loose d
        ((isClosed_closure (s := U₀ (k + 1))).isOpen_compl.inter (hP P Subset.rfl).isOpen_compl)
        (fun _ h ↦ h.2)
      obtain ⟨w, ⟨z, ⟨hzcl, hzP⟩, rfl⟩, hwG⟩ :=
        mem_closure_iff.mp hxcl _ ho ⟨y, ⟨hycl, hyP⟩, rfl⟩
      obtain ⟨c, e, heZ, a, haU, heq⟩ := mem_iUnion.mp hwG
      obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose heq hzP
      have hkm : k ≤ mK c := by
        by_contra hlt
        have hlt' : mK c < k := Nat.lt_of_not_ge hlt
        have hym : y ∈ U₀ (mK c) := by_contra fun h ↦ (Nat.find_min hex hlt') h
        exact disjoint_left.mp (hZKdisj c) ⟨d, heZ, y, hym, rfl⟩ hxH
      exact hzcl (subset_closure (hU₀anti (Nat.add_le_add_right hkm 1) haU))

private theorem completelyNormal_port_sep [RegularSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s) {E : P → Set Y}
    (hEo : ∀ p, IsOpen (E p)) (hpE : ∀ p, p.val ∈ E p)
    (hEclP : ∀ p, closure (E p) ∩ P ⊆ {p.val})
    (q : Other p₀) (T : Set (Space B p₀ p₁ loose))
    (hnot : shared B p₀ p₁ loose q ∉ closure T) :
    ∃ O : Set (Space B p₀ p₁ loose),
      IsOpen O ∧ shared B p₀ p₁ loose q ∈ O ∧
      O ⊆ project B p₀ p₁ loose ⁻¹' E q.point ∧ Disjoint (closure O) T := by
  classical
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  have hTc_open : IsOpen (closure T)ᶜ := isClosed_closure.isOpen_compl
  rcases hTc_open.2.2 q hnot with ⟨hlo, hqp⟩ | ⟨U, hUo, hqU, hU⟩
  · cases hlo
    subst q
    have hcopy (b : B) :
        ∃ O' : Set Y, IsOpen O' ∧ p₁.point.val ∈ O' ∧
          closure O' ⊆ (copy B p₀ p₁ true b ⁻¹' (closure T)ᶜ) ∩ E p₁.point :=
      regular_shrink ((hTc_open.1 b).inter (hEo p₁.point))
        ⟨by simpa [copy_shared] using hnot, hpE p₁.point⟩
    choose Ob' hOb'o hpOb' hOb'cl using hcopy
    have hOb'E (b : B) : Ob' b ⊆ E p₁.point :=
      subset_closure.trans ((hOb'cl b).trans inter_subset_right)
    refine ⟨star B p₀ p₁ Ob',
      isOpen_star B p₀ p₁ hOb'o hpOb'
        (fun b z ⟨hz, hzP⟩ ↦ hEP p₁.point ⟨hOb'E b hz, hzP⟩),
      Or.inl rfl, ?_, ?_⟩
    · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
      · simpa only [mem_preimage, project_shared] using hpE p₁.point
      · simpa only [mem_preimage, project_copy] using hOb'E d hy
    · rw [disjoint_left]
      intro x hxcl hxT
      rcases cases_point B p₀ p₁ true x with ⟨b, rfl⟩ | ⟨r, rfl⟩ | ⟨b, y, hyP, rfl⟩
      · have hmem : base B p₀ p₁ true b ∈
            project B p₀ p₁ true ⁻¹' (closure (E p₁.point))ᶜ := by
          simp only [mem_preimage, project_base, mem_compl_iff]
          exact fun h ↦ p₁.ne (Subtype.ext (hEclP p₁.point ⟨h, p₀.property⟩).symm)
        obtain ⟨w, hwO, hwS⟩ := mem_closure_iff.mp hxcl _
          (isClosed_closure.isOpen_compl.preimage (continuous_project B p₀ p₁ true)) hmem
        rcases hwS with rfl | ⟨d, z, hz, rfl⟩
        · exact hwO (by simpa using subset_closure (hpE p₁.point))
        · exact hwO (by simpa using subset_closure (hOb'E d hz))
      · by_cases hrp : r = p₁
        · exact hnot (hrp ▸ subset_closure hxT)
        · have hmem : shared B p₀ p₁ true r ∈
              project B p₀ p₁ true ⁻¹' (closure (E p₁.point))ᶜ := by
            simp only [mem_preimage, project_shared, mem_compl_iff]
            exact fun h ↦ hrp (other_ext (Subtype.ext (hEclP p₁.point ⟨h, r.point.property⟩)))
          obtain ⟨w, hwO, hwS⟩ := mem_closure_iff.mp hxcl _
            (isClosed_closure.isOpen_compl.preimage (continuous_project B p₀ p₁ true)) hmem
          rcases hwS with rfl | ⟨d, z, hz, rfl⟩
          · exact hwO (by simpa using subset_closure (hpE p₁.point))
          · exact hwO (by simpa using subset_closure (hOb'E d hz))
      · have hy : y ∈ closure (Ob' b) := by
          rw [mem_closure_iff]
          intro O hOo hyO
          have ho := open_copy B p₀ p₁ true b
            (hOo.inter (hP P Subset.rfl).isOpen_compl) (fun _ h ↦ h.2)
          obtain ⟨w, ⟨z, ⟨hzO, hzP⟩, rfl⟩, hwS⟩ :=
            mem_closure_iff.mp hxcl _ ho ⟨y, ⟨hyO, hyP⟩, rfl⟩
          rcases hwS with he | ⟨d, a, ha, he⟩
          · exact (hzP (((copy_eq_shared_iff B p₀ p₁ true).mp he).symm ▸
              p₁.point.property)).elim
          · obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ true he hzP
            exact ⟨z, hzO, ha⟩
        exact (hOb'cl b hy).1 (subset_closure hxT)
  · obtain ⟨O', hO'o, hqO', hO'cl⟩ :=
      regular_shrink (hUo.inter (hEo q.point)) ⟨hqU, hpE q.point⟩
    let O := tube B p₀ p₁ loose q O'
    refine ⟨O,
      isOpen_tube B p₀ p₁ loose q hO'o hqO'
        (fun z ⟨hz, hzP⟩ ↦ hEP q.point ⟨(hO'cl (subset_closure hz)).2, hzP⟩),
      Or.inl rfl,
      (tube_subset_preimage_project B p₀ p₁ loose q hqO').trans
        (preimage_mono (subset_closure.trans (hO'cl.trans inter_subset_right))), ?_⟩
    rw [disjoint_left]
    intro x hxcl hxT
    have hsub : O ⊆ project B p₀ p₁ loose ⁻¹' closure O' :=
      (tube_subset_preimage_project B p₀ p₁ loose q hqO').trans (preimage_mono subset_closure)
    have hxcl' : project B p₀ p₁ loose x ∈ closure O' :=
      (isClosed_closure.preimage
        (continuous_project B p₀ p₁ loose)).closure_subset_iff.mpr hsub hxcl
    have hxU : project B p₀ p₁ loose x ∈ U := (hO'cl hxcl').1
    rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨r, rfl⟩ | ⟨b, y, _, rfl⟩
    · exact hU b p₀.val (by simpa using hxU) (by rw [copy_base]; exact subset_closure hxT)
    · have hsubE : project B p₀ p₁ loose (shared B p₀ p₁ loose r) ∈ E q.point := (hO'cl hxcl').2
      have hrq : r = q := other_ext (Subtype.ext (hEP q.point ⟨hsubE, r.point.property⟩))
      exact hnot (hrq ▸ subset_closure hxT)
    · exact hU b y (by simpa using hxU) (subset_closure hxT)

theorem completelyNormal_iff [FirstCountableTopology Y] [ParacompactSpace Y] [T2Space Y]
    [CompletelyNormalSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    CompletelyNormalSpace B ↔ CompletelyNormalSpace (Space B p₀ p₁ loose) := by
  classical
  constructor
  · intro _
    let := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
    obtain ⟨E, hEo, hpE, hEclP, hEdisc⟩ := shrink_port_expansion (P := P) hP
    obtain ⟨U₀, hU₀o, hpU₀, hU₀E, hU₀cl, hU₀bas⟩ :=
      exists_nested_basis p₀.val (hEo p₀) (hpE p₀)
    constructor
    intro H K hHK hKH
    -- Step 1: Separate `H ∩ base '' B` and `K ∩ base '' B` with collared neighbourhoods
    have hH₀K₀ : Disjoint (closure (base B p₀ p₁ loose ⁻¹' H)) (base B p₀ p₁ loose ⁻¹' K) := by
      rw [disjoint_left]
      intro b hbH hbK
      exact disjoint_left.mp hHK
        ((continuous_base B p₀ p₁ loose).closure_preimage_subset H hbH) hbK
    have hK₀H₀ : Disjoint (base B p₀ p₁ loose ⁻¹' H) (closure (base B p₀ p₁ loose ⁻¹' K)) := by
      rw [disjoint_left]
      intro b hbH hbK
      exact disjoint_left.mp hKH hbH
        ((continuous_base B p₀ p₁ loose).closure_preimage_subset K hbK)
    obtain ⟨VH, VK, hVHo, hVKo, hH₀VH, hK₀VK, hVHVK⟩ :=
      separatedNhds_iff_disjoint.mpr (completely_normal hH₀K₀ hK₀H₀)
    obtain ⟨GH, GK, hGHo, hGKo, hGHE, hGKE, hH_GH, hK_GK, hGHGK, hclGH_K, hclGK_H⟩ :=
      completelyNormal_collar_sep B p₀ p₁ loose hP hEo hpE hEclP hEdisc hU₀o hpU₀ hU₀E hU₀cl
        hU₀bas hHK hKH hVHo hVKo hH₀VH hK₀VK hVHVK
    -- Step 2: Separate shared ports `q ∈ H` from `K` and `q ∈ K` from `H` inside `E q`
    have hport_sep (q : Other p₀) (T : Set (Space B p₀ p₁ loose))
        (hnot : shared B p₀ p₁ loose q ∉ closure T) :=
      completelyNormal_port_sep B p₀ p₁ loose hP hEo hpE hEclP q T hnot
    let SH (q : Other p₀) : Set (Space B p₀ p₁ loose) :=
      if hq : shared B p₀ p₁ loose q ∈ H then
        (hport_sep q K (disjoint_left.mp hKH hq)).choose
      else ∅
    let SK (q : Other p₀) : Set (Space B p₀ p₁ loose) :=
      if hq : shared B p₀ p₁ loose q ∈ K then
        (hport_sep q H (disjoint_right.mp hHK hq)).choose
      else ∅
    have hSH_o (q : Other p₀) : IsOpen (SH q) := by
      dsimp only [SH]; split_ifs with hq
      · exact (hport_sep q K (disjoint_left.mp hKH hq)).choose_spec.1
      · exact isOpen_empty
    have hSK_o (q : Other p₀) : IsOpen (SK q) := by
      dsimp only [SK]; split_ifs with hq
      · exact (hport_sep q H (disjoint_right.mp hHK hq)).choose_spec.1
      · exact isOpen_empty
    have hSH_E (q : Other p₀) : SH q ⊆ project B p₀ p₁ loose ⁻¹' E q.point := by
      dsimp only [SH]; split_ifs with hq
      · exact (hport_sep q K (disjoint_left.mp hKH hq)).choose_spec.2.2.1
      · exact empty_subset _
    have hSK_E (q : Other p₀) : SK q ⊆ project B p₀ p₁ loose ⁻¹' E q.point := by
      dsimp only [SK]; split_ifs with hq
      · exact (hport_sep q H (disjoint_right.mp hHK hq)).choose_spec.2.2.1
      · exact empty_subset _
    have hSH_disjK (q : Other p₀) : Disjoint (closure (SH q)) K := by
      dsimp only [SH]; split_ifs with hq
      · exact (hport_sep q K (disjoint_left.mp hKH hq)).choose_spec.2.2.2
      · simp only [isClosed_empty, IsClosed.closure_eq, empty_disjoint]
    have hSK_disjH (q : Other p₀) : Disjoint H (closure (SK q)) := by
      dsimp only [SK]; split_ifs with hq
      · exact (hport_sep q H (disjoint_right.mp hHK hq)).choose_spec.2.2.2.symm
      · simp only [isClosed_empty, IsClosed.closure_eq, disjoint_empty]
    have hSH_lf : LocallyFinite SH := by
      intro x
      obtain ⟨U, hUo, hxU, hU⟩ := hEdisc (project B p₀ p₁ loose x)
      refine ⟨project B p₀ p₁ loose ⁻¹' U,
        (hUo.preimage (continuous_project B p₀ p₁ loose)).mem_nhds hxU, ?_⟩
      apply Set.Subsingleton.finite
      rintro q₁ ⟨w₁, hw₁S, hw₁U⟩ q₂ ⟨w₂, hw₂S, hw₂U⟩
      exact other_ext (hU q₁.point q₂.point
        ⟨project B p₀ p₁ loose w₁, hw₁U, subset_closure (hSH_E q₁ hw₁S)⟩
        ⟨project B p₀ p₁ loose w₂, hw₂U, subset_closure (hSH_E q₂ hw₂S)⟩)
    have hSK_lf : LocallyFinite SK := by
      intro x
      obtain ⟨U, hUo, hxU, hU⟩ := hEdisc (project B p₀ p₁ loose x)
      refine ⟨project B p₀ p₁ loose ⁻¹' U,
        (hUo.preimage (continuous_project B p₀ p₁ loose)).mem_nhds hxU, ?_⟩
      apply Set.Subsingleton.finite
      rintro q₁ ⟨w₁, hw₁S, hw₁U⟩ q₂ ⟨w₂, hw₂S, hw₂U⟩
      exact other_ext (hU q₁.point q₂.point
        ⟨project B p₀ p₁ loose w₁, hw₁U, subset_closure (hSK_E q₁ hw₁S)⟩
        ⟨project B p₀ p₁ loose w₂, hw₂U, subset_closure (hSK_E q₂ hw₂S)⟩)
    let AH : Set (Space B p₀ p₁ loose) := GH ∪ ⋃ q, SH q
    let AK : Set (Space B p₀ p₁ loose) := GK ∪ ⋃ q, SK q
    have hAHo : IsOpen AH := hGHo.union (isOpen_iUnion hSH_o)
    have hAKo : IsOpen AK := hGKo.union (isOpen_iUnion hSK_o)
    have hAHAK : Disjoint AH AK := by
      rw [disjoint_left]
      rintro x (hxG | hxS) (hyG | hyS)
      · exact disjoint_left.mp hGHGK hxG hyG
      · obtain ⟨q, hq⟩ := mem_iUnion.mp hyS
        have hdisj :=
          (hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono subset_closure subset_closure
        exact disjoint_left.mp hdisj (hGHE hxG) (hSK_E q hq)
      · obtain ⟨q, hq⟩ := mem_iUnion.mp hxS
        have hdisj :=
          (hEdisc.pairwiseDisjoint (fun h ↦ q.ne h.symm)).mono subset_closure subset_closure
        exact disjoint_left.mp hdisj (hGKE hyG) (hSH_E q hq)
      · obtain ⟨q₁, hq₁⟩ := mem_iUnion.mp hxS
        obtain ⟨q₂, hq₂⟩ := mem_iUnion.mp hyS
        by_cases heq : q₁ = q₂
        · subst q₂
          dsimp only [SH] at hq₁
          dsimp only [SK] at hq₂
          split_ifs at hq₁ hq₂ with h₁ h₂
          · exact disjoint_left.mp hHK (subset_closure h₁) h₂
          · exact notMem_empty x hq₂
          · exact notMem_empty x hq₁
          · exact notMem_empty x hq₁
        · have hdisj := (hEdisc.pairwiseDisjoint (fun h ↦ heq (other_ext h))).mono
            subset_closure subset_closure
          exact disjoint_left.mp hdisj (hSH_E q₁ hq₁) (hSK_E q₂ hq₂)
    have hclAH_K : Disjoint (closure AH) K := by
      rw [closure_union, hSH_lf.closure_iUnion]
      exact hclGH_K.union_left (disjoint_iUnion_left.mpr hSH_disjK)
    have hclAK_H : Disjoint H (closure AK) := by
      rw [closure_union, hSK_lf.closure_iUnion]
      exact hclGK_H.union_right (disjoint_iUnion_right.mpr hSK_disjH)
    -- Step 3: Separate nonport traces on each open copy `copy b '' Pᶜ`
    have hcopy_sep (b : B) :
        ∃ OH OK : Set Y, IsOpen OH ∧ IsOpen OK ∧ OH ⊆ Pᶜ ∧ OK ⊆ Pᶜ ∧
          (copy B p₀ p₁ loose b ⁻¹' H) \ P ⊆ OH ∧
          (copy B p₀ p₁ loose b ⁻¹' K) \ P ⊆ OK ∧
          Disjoint OH OK := by
      have h1 : Disjoint (closure ((copy B p₀ p₁ loose b ⁻¹' H) \ P))
          ((copy B p₀ p₁ loose b ⁻¹' K) \ P) := by
        rw [disjoint_left]
        intro y hyH hyK
        exact disjoint_left.mp hHK
          ((continuous_copy B p₀ p₁ loose b).closure_preimage_subset H
            (closure_mono sdiff_subset hyH)) hyK.1
      have h2 : Disjoint ((copy B p₀ p₁ loose b ⁻¹' H) \ P)
          (closure ((copy B p₀ p₁ loose b ⁻¹' K) \ P)) := by
        rw [disjoint_left]
        intro y hyH hyK
        exact disjoint_left.mp hKH hyH.1
          ((continuous_copy B p₀ p₁ loose b).closure_preimage_subset K
            (closure_mono sdiff_subset hyK))
      obtain ⟨OH, OK, hOHo, hOKo, hsubH, hsubK, hdisj⟩ :=
        separatedNhds_iff_disjoint.mpr (completely_normal h1 h2)
      refine ⟨OH ∩ Pᶜ, OK ∩ Pᶜ,
        hOHo.inter (hP P Subset.rfl).isOpen_compl,
        hOKo.inter (hP P Subset.rfl).isOpen_compl,
        inter_subset_right, inter_subset_right,
        fun y hy ↦ ⟨hsubH hy, hy.2⟩,
        fun y hy ↦ ⟨hsubK hy, hy.2⟩,
        hdisj.mono inter_subset_left inter_subset_left⟩
    choose OH OK hOHo hOKo hOHP hOKP hH_OH hK_OK hOHOK using hcopy_sep
    let UH : Set (Space B p₀ p₁ loose) :=
      AH ∪ ((⋃ b, copy B p₀ p₁ loose b '' OH b) \ closure AK)
    let UK : Set (Space B p₀ p₁ loose) :=
      AK ∪ ((⋃ b, copy B p₀ p₁ loose b '' OK b) \ closure AH)
    refine separatedNhds_iff_disjoint.mp ⟨UH, UK, ?_, ?_, ?_, ?_, ?_⟩
    · exact hAHo.union ((isOpen_iUnion fun b ↦
        open_copy B p₀ p₁ loose b (hOHo b) (fun _ hy ↦ hOHP b hy)).sdiff isClosed_closure)
    · exact hAKo.union ((isOpen_iUnion fun b ↦
        open_copy B p₀ p₁ loose b (hOKo b) (fun _ hy ↦ hOKP b hy)).sdiff isClosed_closure)
    · intro x hxH
      rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
      · exact Or.inl (Or.inl (hH_GH b hxH))
      · refine Or.inl (Or.inr (mem_iUnion.mpr ⟨q, ?_⟩))
        simp only [SH, hxH, ↓reduceDIte]
        exact (hport_sep q K (disjoint_left.mp hKH hxH)).choose_spec.2.1
      · exact Or.inr ⟨mem_iUnion.mpr ⟨b, y, hH_OH b ⟨hxH, hyP⟩, rfl⟩,
          disjoint_left.mp hclAK_H hxH⟩
    · intro x hxK
      rcases cases_point B p₀ p₁ loose x with ⟨c, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
      · exact Or.inl (Or.inl (hK_GK c hxK))
      · refine Or.inl (Or.inr (mem_iUnion.mpr ⟨q, ?_⟩))
        simp only [SK, hxK, ↓reduceDIte]
        exact (hport_sep q H (disjoint_right.mp hHK hxK)).choose_spec.2.1
      · exact Or.inr ⟨mem_iUnion.mpr ⟨b, y, hK_OK b ⟨hxK, hyP⟩, rfl⟩,
          disjoint_right.mp hclAH_K hxK⟩
    · rw [disjoint_left]
      rintro x (hxA | ⟨hxO, hxnot⟩) (hyA | ⟨hyO, hynot⟩)
      · exact disjoint_left.mp hAHAK hxA hyA
      · exact hynot (subset_closure hxA)
      · exact hxnot (subset_closure hyA)
      · obtain ⟨b₁, y₁, hy₁, rfl⟩ := mem_iUnion.mp hxO
        obtain ⟨b₂, y₂, hy₂, he⟩ := mem_iUnion.mp hyO
        obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he.symm (hOHP b₁ hy₁)
        exact disjoint_left.mp (hOHOK b₁) hy₁ hy₂
  · intro _
    exact (isClosedEmbedding_base B p₀ p₁ loose hP).isInducing.completelyNormalSpace

private theorem perfectlyNormal_port_closed
    {E : P → Set Y} (hpE : ∀ p, p.val ∈ E p)
    (hEclP : ∀ p, closure (E p) ∩ P ⊆ {p.val})
    (hEdisc : IsDiscreteFamily fun p ↦ closure (E p))
    {Uq : Other p₀ → ℕ → Set Y} (hpUq : ∀ q n, q.point.val ∈ Uq q n)
    (hUqE : ∀ q n, Uq q n ⊆ E q.point) (hUqcl : ∀ q n, closure (Uq q (n + 1)) ⊆ Uq q n)
    (Q : Set (Other p₀)) (n : ℕ) :
    IsClosed (⋃ q : ↥Q, insert (shared B p₀ p₁ loose q.val)
      {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y}) := by
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  have hpiece_cl (q : ↥Q) :
      IsClosed (insert (shared B p₀ p₁ loose q.val)
        {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y}) := by
    rw [← isOpen_compl_iff]
    have hclsub : closure (Uq q.val (n + 1)) ⊆ E q.val.point :=
      (hUqcl q.val n).trans (hUqE q.val n)
    refine ⟨fun b ↦ ?_, fun b _ ↦ ?_, fun r hr ↦ ?_⟩
    · have he : copy B p₀ p₁ loose b ⁻¹'
          (insert (shared B p₀ p₁ loose q.val)
            {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y})ᶜ =
          (closure (Uq q.val (n + 1)))ᶜ := by
        ext y
        simp only [mem_preimage, mem_compl_iff, mem_insert_iff, mem_ofPred_eq,
          copy_eq_shared_iff B p₀ p₁ loose]
        constructor
        · intro h hy
          exact h (Or.inr ⟨b, y, hy, rfl⟩)
        · rintro h (rfl | ⟨d, z, hz, he⟩)
          · exact h (subset_closure (hpUq q.val (n + 1)))
          · have hyz : y = z := by simpa only [
              project_copy] using congrArg (project B p₀ p₁ loose) he
            exact h (hyz ▸ hz)
      rw [he]
      exact isClosed_closure.isOpen_compl
    · refine ⟨(closure (Uq q.val (n + 1)))ᶜ, univ, isClosed_closure.isOpen_compl, isOpen_univ,
        fun h ↦ q.val.ne (Subtype.ext (hEP q.val.point ⟨hclsub h, p₀.property⟩).symm),
        trivial, fun d _ y hy hmem ↦ ?_⟩
      rcases hmem with he | ⟨e, z, hz, he⟩
      · exact hy (((copy_eq_shared_iff B p₀ p₁ loose).mp he).symm ▸
          subset_closure (hpUq q.val (n + 1)))
      · have hyz : y = z := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he
        exact hy (hyz ▸ hz)
    · refine Or.inr ⟨(closure (Uq q.val (n + 1)))ᶜ, isClosed_closure.isOpen_compl,
        fun h ↦ hr (Or.inl (congrArg (shared B p₀ p₁ loose)
          (other_ext (Subtype.ext (hEP q.val.point ⟨hclsub h, r.point.property⟩))))),
        fun d y hy hmem ↦ ?_⟩
      rcases hmem with he | ⟨e, z, hz, he⟩
      · exact hy (((copy_eq_shared_iff B p₀ p₁ loose).mp he).symm ▸
          subset_closure (hpUq q.val (n + 1)))
      · have hyz : y = z := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he
        exact hy (hyz ▸ hz)
  have hlf : LocallyFinite fun q : ↥Q ↦
      insert (shared B p₀ p₁ loose q.val)
        {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y} := by
    intro x
    obtain ⟨U, hUo, hxU, hU⟩ := hEdisc (project B p₀ p₁ loose x)
    refine ⟨project B p₀ p₁ loose ⁻¹' U,
      (hUo.preimage (continuous_project B p₀ p₁ loose)).mem_nhds hxU, ?_⟩
    apply Set.Subsingleton.finite
    rintro q₁ ⟨w₁, hw₁, hw₁U⟩ q₂ ⟨w₂, hw₂, hw₂U⟩
    have hmemE (q : ↥Q) (w : Space B p₀ p₁ loose)
        (hw : w ∈ insert (shared B p₀ p₁ loose q.val)
          {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y}) :
        project B p₀ p₁ loose w ∈ closure (E q.val.point) := by
      rcases hw with rfl | ⟨d, y, hy, rfl⟩
      · simpa only [project_shared] using subset_closure (hpE q.val.point)
      · simpa only [project_copy] using subset_closure (hUqE q.val n (hUqcl q.val n hy))
    exact Subtype.ext (other_ext (hU q₁.val.point q₂.val.point
      ⟨project B p₀ p₁ loose w₁, hw₁U, hmemE q₁ w₁ hw₁⟩
      ⟨project B p₀ p₁ loose w₂, hw₂U, hmemE q₂ w₂ hw₂⟩))
  exact hlf.isClosed_iUnion hpiece_cl

private theorem perfectlyNormal_loose_piece [RegularSpace Y]
    {E : P → Set Y} (hEo : ∀ p, IsOpen (E p)) (hpE : ∀ p, p.val ∈ E p)
    (hEclP : ∀ p, closure (E p) ∩ P ⊆ {p.val})
    {W : Set (Space B p₀ p₁ loose)} (hWo : IsOpen W) :
    ∃ L₁ : Set (Space B p₀ p₁ loose),
      IsClosed L₁ ∧ L₁ ⊆ W ∧
      (loose = true → shared B p₀ p₁ loose p₁ ∈ W → shared B p₀ p₁ loose p₁ ∈ L₁) := by
  classical
  have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
  cases loose with
  | false => exact ⟨∅, isClosed_empty, empty_subset _, fun h _ ↦ by cases h⟩
  | true =>
    by_cases hmem : shared B p₀ p₁ true p₁ ∈ W
    · have hcopy (b : B) :
          ∃ O' : Set Y, IsOpen O' ∧ p₁.point.val ∈ O' ∧
            closure O' ⊆ (copy B p₀ p₁ true b ⁻¹' W) ∩ E p₁.point :=
        regular_shrink ((hWo.1 b).inter (hEo p₁.point))
          ⟨by simpa only [mem_preimage, copy_shared] using hmem, hpE p₁.point⟩
      choose Ob' hOb'o hpOb' hOb'cl using hcopy
      let L₁ : Set (Space B p₀ p₁ true) :=
        insert (shared B p₀ p₁ true p₁)
          {x | ∃ d : B, ∃ y ∈ closure (Ob' d), x = copy B p₀ p₁ true d y}
      refine ⟨L₁, ?_, ?_, fun _ _ ↦ Or.inl rfl⟩
      · rw [← isOpen_compl_iff]
        refine ⟨fun b ↦ ?_, fun b _ ↦ ?_, fun r hr ↦ ?_⟩
        · have he : copy B p₀ p₁ true b ⁻¹' L₁ᶜ = (closure (Ob' b))ᶜ := by
            ext y
            simp only [L₁, mem_preimage, mem_compl_iff, mem_insert_iff, mem_ofPred_eq,
              copy_eq_shared_iff B p₀ p₁ true]
            constructor
            · intro h hy
              exact h (Or.inr ⟨b, y, hy, rfl⟩)
            · rintro h (rfl | ⟨d, z, hz, he⟩)
              · exact h (subset_closure (hpOb' b))
              · by_cases hzP : z ∈ P
                · have hzp : z = p₁.point.val := hEP p₁.point ⟨(hOb'cl d hz).2, hzP⟩
                  have hyz : y = z := by simpa only [
                      project_copy] using congrArg (project B p₀ p₁ true) he
                  exact h ((hyz.trans hzp).symm ▸ subset_closure (hpOb' b))
                · obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ true he.symm hzP
                  exact h hz
          rw [he]
          exact isClosed_closure.isOpen_compl
        · refine ⟨(closure (E p₁.point))ᶜ, univ, isClosed_closure.isOpen_compl, isOpen_univ,
            fun h ↦ p₁.ne (Subtype.ext (hEclP p₁.point ⟨h, p₀.property⟩).symm),
            trivial, fun d _ y hy hmem' ↦ ?_⟩
          rcases hmem' with he | ⟨e, z, hz, he⟩
          · exact hy (((copy_eq_shared_iff B p₀ p₁ true).mp he).symm ▸
              subset_closure (hpE p₁.point))
          · have hyz : y = z := by simpa only [
              project_copy] using congrArg (project B p₀ p₁ true) he
            exact hy (hyz ▸ subset_closure (hOb'cl e hz).2)
        · by_cases hrp : r = p₁
          · exact Or.inl ⟨rfl, hrp⟩
          · refine Or.inr ⟨(closure (E p₁.point))ᶜ, isClosed_closure.isOpen_compl,
              fun h ↦ hrp (other_ext (Subtype.ext (hEclP p₁.point ⟨h, r.point.property⟩))),
              fun d y hy hmem' ↦ ?_⟩
            rcases hmem' with he | ⟨e, z, hz, he⟩
            · exact hy (((copy_eq_shared_iff B p₀ p₁ true).mp he).symm ▸
                subset_closure (hpE p₁.point))
            · have hyz : y = z := by simpa only [
                project_copy] using congrArg (project B p₀ p₁ true) he
              exact hy (hyz ▸ subset_closure (hOb'cl e hz).2)
      · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
        · exact hmem
        · exact (hOb'cl d hy).1
    · exact ⟨∅, isClosed_empty, empty_subset _, fun _ h ↦ (hmem h).elim⟩

private theorem perfectlyNormal_bulk_closed
    {O : Set Y} (hOo : IsOpen O) (hPO : P ⊆ O) {C : B → Set Y} (hCc : ∀ b, IsClosed (C b)) :
    IsClosed (⋃ b : B, copy B p₀ p₁ loose b '' (C b ∩ Oᶜ)) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun b ↦ ?_, fun b _ ↦ ?_, fun q _ ↦ ?_⟩
  · have he : copy B p₀ p₁ loose b ⁻¹' (⋃ d : B, copy B p₀ p₁ loose d '' (C d ∩ Oᶜ))ᶜ =
        (C b ∩ Oᶜ)ᶜ := by
      ext y
      simp only [mem_preimage, mem_compl_iff, mem_iUnion, mem_image]
      constructor
      · intro h hy
        exact h ⟨b, y, hy, rfl⟩
      · rintro h ⟨d, a, ⟨haC, haO⟩, he⟩
        have haP : a ∉ P := fun hp ↦ haO (hPO hp)
        obtain ⟨rfl, rfl⟩ := sameCopy B p₀ p₁ loose he haP
        exact h ⟨haC, haO⟩
    rw [he]
    exact ((hCc b).inter hOo.isClosed_compl).isOpen_compl
  · refine ⟨O, univ, hOo, isOpen_univ, hPO p₀.property, trivial, fun d _ y hy hmem ↦ ?_⟩
    obtain ⟨e, a, ⟨_, haO⟩, he⟩ := mem_iUnion.mp hmem
    have hya : y = a := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he.symm
    exact haO (hya ▸ hy)
  · refine Or.inr ⟨O, hOo, hPO q.point.property, fun d y hy hmem ↦ ?_⟩
    obtain ⟨e, a, ⟨_, haO⟩, he⟩ := mem_iUnion.mp hmem
    have hya : y = a := by simpa only [project_copy] using congrArg (project B p₀ p₁ loose) he.symm
    exact haO (hya ▸ hy)

theorem perfectlyNormal_iff [FirstCountableTopology Y] [ParacompactSpace Y] [T2Space Y]
    [PerfectlyNormalSpace Y] (hP : ∀ s ⊆ P, IsClosed s) :
    PerfectlyNormalSpace B ↔ PerfectlyNormalSpace (Space B p₀ p₁ loose) := by
  classical
  constructor
  · intro _
    let := normalSpace_of_paracompactSpace_of_t2Space (X := Y)
    let := completelyNormal_iff B p₀ p₁ loose hP |>.mp inferInstance
    obtain ⟨E, hEo, hpE, hEclP, hEdisc⟩ := shrink_port_expansion (P := P) hP
    have hEP (p : P) : E p ∩ P ⊆ {p.val} := fun z ⟨hz, hzP⟩ ↦ hEclP p ⟨subset_closure hz, hzP⟩
    obtain ⟨U₀, hU₀o, hpU₀, hU₀E, hU₀cl, hU₀bas⟩ :=
      exists_nested_basis p₀.val (hEo p₀) (hpE p₀)
    have hP_gdelta : IsGδ P := (hP P Subset.rfl).isGδ
    obtain ⟨O_P, hO_Po, hO_Peq⟩ := isGδ_iff_eq_iInter_nat.mp hP_gdelta
    have hq_bas (q : Other p₀) := exists_nested_basis q.point.val (hEo q.point) (hpE q.point)
    choose Uq hUqo hpUq hUqE hUqcl hUqbas using hq_bas
    refine { toNormalSpace := inferInstance, closed_gdelta := fun {S} hSc ↦ ?_ }
    let W := Sᶜ
    have hWo : IsOpen W := hSc.isOpen_compl
    -- Part 1: Cover `W ∩ base '' B`
    let Vb (n : ℕ) : Set B :=
      ⋃ (V : {V : Set B // IsOpen V ∧ collar B p₀ p₁ loose (U₀ n) V ⊆ W}), V.val
    have hVbo (n : ℕ) : IsOpen (Vb n) := isOpen_iUnion fun V ↦ V.property.1
    have hVb_gdelta (n : ℕ) : ∃ E : ℕ → Set B, (∀ k, IsClosed (E k)) ∧ ⋃ k, E k = Vb n := by
      obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.mp (hVbo n).isClosed_compl.isGδ
      refine ⟨fun k ↦ (G k)ᶜ, fun k ↦ (hGo k).isClosed_compl, ?_⟩
      rw [← compl_iInter, ← hGeq, compl_compl]
    choose Eb hEbc hEbeq using hVb_gdelta
    let K_base (n k : ℕ) : Set (Space B p₀ p₁ loose) :=
      collar B p₀ p₁ loose (closure (U₀ (n + 1))) (Eb n k)
    have hK_base_sub (n k : ℕ) : K_base n k ⊆ W := by
      rintro _ ⟨d, hd, y, hy, rfl⟩
      have hdV : d ∈ Vb n := hEbeq n ▸ mem_iUnion.mpr ⟨k, hd⟩
      obtain ⟨V, hV⟩ := mem_iUnion.mp hdV
      exact V.property.2 ⟨d, hV, y, hU₀cl n hy, rfl⟩
    have hK_base_closed (n k : ℕ) : IsClosed (K_base n k) := by
      rw [← closure_subset_iff_isClosed]
      have hsub := closure_collar_subset B p₀ p₁ loose
        (U := closure (U₀ (n + 1))) (V := Eb n k)
        (fun z ⟨hz, hzP⟩ ↦ by
          rw [closure_closure] at hz
          exact hEP p₀ ⟨hU₀E n (hU₀cl n hz), hzP⟩) hP
      simpa only [closure_closure, (hEbc n k).closure_eq] using hsub
    -- Part 2: Cover `W ∩ range shared`
    let Q_good (n : ℕ) : Set (Other p₀) :=
      {q | (loose = false ∨ q ≠ p₁) ∧ tube B p₀ p₁ loose q (Uq q n) ⊆ W}
    let L_port (n : ℕ) : Set (Space B p₀ p₁ loose) :=
      ⋃ q : ↥(Q_good n), insert (shared B p₀ p₁ loose q.val)
        {x | ∃ d : B, ∃ y ∈ closure (Uq q.val (n + 1)), x = copy B p₀ p₁ loose d y}
    have hL_port_sub (n : ℕ) : L_port n ⊆ W := by
      rintro _ hx
      obtain ⟨q, hq⟩ := mem_iUnion.mp hx
      rcases hq with rfl | ⟨d, y, hy, rfl⟩
      · exact q.property.2 (Or.inl rfl)
      · exact q.property.2 (Or.inr ⟨d, y, hUqcl q.val n hy, rfl⟩)
    have hL_port_closed (n : ℕ) : IsClosed (L_port n) :=
      perfectlyNormal_port_closed B p₀ p₁ loose hpE hEclP hEdisc hpUq hUqE hUqcl (Q_good n) n
    obtain ⟨L₁, hL₁c, hL₁sub, hL₁cov⟩ :=
      perfectlyNormal_loose_piece B p₀ p₁ loose hEo hpE hEclP hWo
    -- Part 3: Cover `W \ (range base ∪ range shared)`
    have hcopy_fsigma (b : B) :
        ∃ C : ℕ → Set Y, (∀ m, IsClosed (C m)) ∧ ⋃ m, C m = copy B p₀ p₁ loose b ⁻¹' W := by
      obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.mp (hWo.1 b).isClosed_compl.isGδ
      refine ⟨fun m ↦ (G m)ᶜ, fun m ↦ (hGo m).isClosed_compl, ?_⟩
      rw [← compl_iInter, ← hGeq, compl_compl]
    choose Cb hCbc hCbeq using hcopy_fsigma
    let M_bulk (k m : ℕ) : Set (Space B p₀ p₁ loose) :=
      ⋃ b : B, copy B p₀ p₁ loose b '' (Cb b m ∩ (O_P k)ᶜ)
    have hM_sub (k m : ℕ) : M_bulk k m ⊆ W := by
      rintro _ hx
      obtain ⟨b, y, ⟨hyC, _⟩, rfl⟩ := mem_iUnion.mp hx
      have : y ∈ copy B p₀ p₁ loose b ⁻¹' W := hCbeq b ▸ mem_iUnion.mpr ⟨m, hyC⟩
      exact this
    have hM_closed (k m : ℕ) : IsClosed (M_bulk k m) :=
      perfectlyNormal_bulk_closed B p₀ p₁ loose (hO_Po k)
        (hO_Peq.symm ▸ iInter_subset _ k) (fun b ↦ hCbc b m)
    -- Combine the countably many closed sets covering `W = Sᶜ`
    let Pieces : (ℕ × ℕ) ⊕ ℕ ⊕ Unit ⊕ (ℕ × ℕ) → Set (Space B p₀ p₁ loose)
      | .inl (n, k) => K_base n k
      | .inr (.inl n) => L_port n
      | .inr (.inr (.inl ())) => L₁
      | .inr (.inr (.inr (k, m))) => M_bulk k m
    have hP_cl (idx) : IsClosed (Pieces idx) := by
      rcases idx with ⟨n, k⟩ | n | ⟨⟩ | ⟨k, m⟩
      · exact hK_base_closed n k
      · exact hL_port_closed n
      · exact hL₁c
      · exact hM_closed k m
    have hP_eq : ⋃ idx, Pieces idx = W := by
      apply Subset.antisymm
      · refine iUnion_subset fun idx ↦ ?_
        rcases idx with ⟨n, k⟩ | n | ⟨⟩ | ⟨k, m⟩
        · exact hK_base_sub n k
        · exact hL_port_sub n
        · exact hL₁sub
        · exact hM_sub k m
      · intro x hxW
        rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, y, hyP, rfl⟩
        · obtain ⟨U, V, hUo, hVo, hpU, hbV, hUV⟩ := hWo.2.1 b hxW
          obtain ⟨n, _, hn⟩ := hU₀bas.mem_iff.mp (hUo.mem_nhds hpU)
          have hbVn : b ∈ Vb n := mem_iUnion.mpr
            ⟨⟨V, hVo, fun _ ⟨d, hd, y, hy, he⟩ ↦ he.symm ▸ hUV d hd y (hn hy)⟩, hbV⟩
          obtain ⟨k, hk⟩ := mem_iUnion.mp (hEbeq n ▸ hbVn)
          exact mem_iUnion.mpr ⟨.inl (n, k), b, hk, p₀.val, subset_closure (hpU₀ _),
            (copy_base _ _ _ _ _).symm⟩
        · rcases hWo.2.2 q hxW with ⟨hlo, hqp⟩ | ⟨U, hUo, hqU, hU⟩
          · subst q
            exact mem_iUnion.mpr ⟨.inr (.inr (.inl ())), hL₁cov hlo hxW⟩
          · by_cases hcase : loose = true ∧ q = p₁
            · rcases hcase with ⟨hlo, hqp⟩
              subst q
              exact mem_iUnion.mpr ⟨.inr (.inr (.inl ())), hL₁cov hlo hxW⟩
            · obtain ⟨n, _, hn⟩ := (hUqbas q).mem_iff.mp (hUo.mem_nhds hqU)
              have hqgood : q ∈ Q_good n := by
                refine ⟨?_, ?_⟩
                · by_cases hlo : loose = false
                  · exact Or.inl hlo
                  · right
                    intro hqp
                    exact hcase ⟨Bool.eq_true_of_not_eq_false hlo, hqp⟩
                · rintro _ (rfl | ⟨d, y, hy, rfl⟩)
                  · exact hxW
                  · exact hU d y (hn hy)
              exact mem_iUnion.mpr ⟨.inr (.inl n),
                mem_iUnion.mpr ⟨⟨q, hqgood⟩, Or.inl rfl⟩⟩
        · have hyO : ∃ k, y ∉ O_P k := by
            by_contra! hall
            exact hyP (hO_Peq ▸ mem_iInter.mpr hall)
          obtain ⟨k, hk⟩ := hyO
          have hyW : y ∈ copy B p₀ p₁ loose b ⁻¹' W := hxW
          obtain ⟨m, hm⟩ := mem_iUnion.mp (hCbeq b ▸ hyW)
          exact mem_iUnion.mpr ⟨.inr (.inr (.inr (k, m))),
            mem_iUnion.mpr ⟨b, y, ⟨hm, hk⟩, rfl⟩⟩
    have hS_eq : S = ⋂ idx, (Pieces idx)ᶜ := by
      rw [← compl_iUnion, hP_eq, compl_compl]
    rw [hS_eq]
    exact IsGδ.iInter_of_isOpen fun idx ↦ (hP_cl idx).isOpen_compl
  · intro _
    exact (isClosedEmbedding_base B p₀ p₁ loose hP).isInducing.perfectlyNormalSpace

/-! ### Connectedness, dispersion, category, Lindelöfness, and cardinality -/

theorem isTotallyDisconnected_fiber [TotallyDisconnectedSpace B]
    (hP : ∀ s ⊆ P, IsClosed s) (y : Y) :
    IsTotallyDisconnected (project B p₀ p₁ loose ⁻¹' {y}) := by
  by_cases hy0 : y = p₀.val
  · subst hy0
    have hsub : project B p₀ p₁ loose ⁻¹' {p₀.val} = range (base B p₀ p₁ loose) := by
      ext x
      rcases cases_point B p₀ p₁ loose x with ⟨b, rfl⟩ | ⟨q, rfl⟩ | ⟨b, z, hzP, rfl⟩
      · simp only [mem_preimage, project_base, mem_singleton_iff, mem_range, exists_apply_eq_apply]
      · simp only [mem_preimage, project_shared, mem_singleton_iff, mem_range]
        refine ⟨fun h ↦ (q.ne (Subtype.ext h)).elim,
          fun ⟨d, hd⟩ ↦ (base_ne_shared B p₀ p₁ loose d q hd).elim⟩
      · simp only [mem_preimage, project_copy, mem_singleton_iff, mem_range]
        refine ⟨fun h ↦ (hzP (h ▸ p₀.property)).elim, ?_⟩
        rintro ⟨d, hd⟩
        exact (hzP (((copy_eq_base_iff B p₀ p₁ loose).mp hd.symm).2 ▸ p₀.property)).elim
    rw [hsub]
    exact (isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding.isTotallyDisconnected_range.mpr
      inferInstance
  · by_cases hyP : y ∈ P
    · let q : Other p₀ := ⟨⟨y, hyP⟩, fun h ↦ hy0 (congrArg Subtype.val h)⟩
      intro s hs _ a ha b hb
      exact (eq_shared_of_project_eq B p₀ p₁ loose q (hs ha)).trans
        (eq_shared_of_project_eq B p₀ p₁ loose q (hs hb)).symm
    · intro s hs hc a ha b hb
      rcases cases_point B p₀ p₁ loose a with ⟨d, rfl⟩ | ⟨q, rfl⟩ | ⟨d, z, hzP, rfl⟩
      · exact (hy0 (show y = p₀.val from (hs ha).symm)).elim
      · have hqy : q.point.val = y := hs ha
        exact (hyP (hqy ▸ q.point.property)).elim
      · have hopen1 : IsOpen (copy B p₀ p₁ loose d '' Pᶜ) :=
          open_copy B p₀ p₁ loose d (hP P Subset.rfl).isOpen_compl (fun _ h ↦ h)
        have hopen2 : IsOpen (⋃ (e : B) (_ : e ≠ d), copy B p₀ p₁ loose e '' Pᶜ) :=
          isOpen_iUnion fun e ↦ isOpen_iUnion fun _ ↦
            open_copy B p₀ p₁ loose e (hP P Subset.rfl).isOpen_compl (fun _ h ↦ h)
        have hcov : s ⊆ (copy B p₀ p₁ loose d '' Pᶜ) ∪
            (⋃ (e : B) (_ : e ≠ d), copy B p₀ p₁ loose e '' Pᶜ) := by
          intro w hw
          rcases cases_point B p₀ p₁ loose w with ⟨e, rfl⟩ | ⟨q, rfl⟩ | ⟨e, z', hz'P, rfl⟩
          · exact (hy0 (show y = p₀.val from (hs hw).symm)).elim
          · have hqy : q.point.val = y := hs hw
            exact (hyP (hqy ▸ q.point.property)).elim
          · by_cases hed : e = d
            · exact Or.inl ⟨z', hz'P, hed ▸ rfl⟩
            · exact Or.inr (mem_iUnion₂.mpr ⟨e, hed, z', hz'P, rfl⟩)
        have hdisj : Disjoint (copy B p₀ p₁ loose d '' Pᶜ)
            (⋃ (e : B) (_ : e ≠ d), copy B p₀ p₁ loose e '' Pᶜ) := by
          rw [disjoint_left]
          rintro w ⟨u, huP, rfl⟩ hw2
          obtain ⟨e, hed, v, _, he⟩ := mem_iUnion₂.mp hw2
          exact hed (sameCopy B p₀ p₁ loose he.symm huP).1.symm
        have hsub : s ⊆ copy B p₀ p₁ loose d '' Pᶜ := by
          intro w hw
          by_contra hnot
          have hne1 : (s ∩ (copy B p₀ p₁ loose d '' Pᶜ)).Nonempty :=
            ⟨copy B p₀ p₁ loose d z, ha, z, hzP, rfl⟩
          have hne2 : (s ∩ (⋃ (e : B) (_ : e ≠ d), copy B p₀ p₁ loose e '' Pᶜ)).Nonempty :=
            ⟨w, hw, (hcov hw).resolve_left hnot⟩
          obtain ⟨u, _, hu1, hu2⟩ := hc _ _ hopen1 hopen2 hcov hne1 hne2
          exact disjoint_left.mp hdisj hu1 hu2
        obtain ⟨z', _, hbz⟩ := hsub hb
        have hzy : z = y := by simpa only [mem_preimage, project_copy,
            mem_singleton_iff] using hs ha
        have hz'y : z' = y := by simpa only [← hbz, mem_preimage, project_copy,
            mem_singleton_iff] using hs hb
        rw [← hbz, hzy, hz'y]

theorem biconnected [Nonempty B] [TotallyDisconnectedSpace B] [PreconnectedSpace Y]
    (hP : ∀ s ⊆ P, IsClosed s)
    (hi : ∀ A D : Set Y, IsPreconnected A → IsPreconnected D →
      ¬A.Subsingleton → ¬D.Subsingleton → (A ∩ D ∩ (P \ {p₀.val})).Nonempty) :
    BiconnectedSpace (Space B p₀ p₁ loose) := by
  have hcov : (univ : Set (Space B p₀ p₁ loose)) = ⋃ b, range (copy B p₀ p₁ loose b) :=
    (eq_univ_of_forall fun x ↦ by
      obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
      exact mem_iUnion.mpr ⟨b, mem_range_self _⟩).symm
  let : PreconnectedSpace (Space B p₀ p₁ loose) := by
    constructor
    rw [hcov]
    exact isPreconnected_iUnion
      ⟨shared B p₀ p₁ loose p₁, mem_iInter.mpr fun b ↦ ⟨_, copy_shared B p₀ p₁ loose b p₁⟩⟩
      (fun b ↦ isPreconnected_range (continuous_copy B p₀ p₁ loose b))
  refine biconnectedSpace_of_core_intersection (continuous_project B p₀ p₁ loose)
    (isTotallyDisconnected_fiber B p₀ p₁ loose hP) _ ?_ hi
  rintro y ⟨hy, hne⟩ a ha b hb
  let z : Other p₀ := ⟨⟨y, hy⟩, fun e ↦ hne (congrArg Subtype.val e)⟩
  exact (eq_shared_of_project_eq B p₀ p₁ loose z ha).trans
    (eq_shared_of_project_eq B p₀ p₁ loose z hb).symm

theorem meagre [Nonempty B] (h : IsMeagre (univ : Set Y)) :
    IsMeagre (univ : Set (Space B p₀ p₁ loose)) := by
  simpa only [preimage_univ] using h.preimage_of_isOpenMap
    (continuous_project B p₀ p₁ loose) (open_project B p₀ p₁ loose)

theorem noCountable [Nonempty B] (h : ¬HasCountableDispersionSet Y) :
    ¬HasCountableDispersionSet (Space B p₀ p₁ loose) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  let b := Classical.arbitrary B
  have he := embedding_copy B p₀ p₁ loose b
  apply h
  refine ⟨copy B p₀ p₁ loose b ⁻¹' D, hc.preimage he.injective, ?_⟩
  intro C hs hC x hx y hy
  exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem notSD [Nonempty B] (h : ¬SequentiallyDiscreteSpace Y) :
    ¬SequentiallyDiscreteSpace (Space B p₀ p₁ loose) := by
  intro hd
  have he := embedding_copy B p₀ p₁ loose (Classical.arbitrary B)
  apply h
  refine ⟨fun u x hu ↦ ?_⟩
  exact (hd.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
    fun _ e ↦ he.injective e

theorem notMetrizable (hP : ∀ s ⊆ P, IsClosed s) (h : ¬MetrizableSpace B) :
    ¬MetrizableSpace (Space B p₀ p₁ loose) := fun _ ↦
  h (isClosedEmbedding_base B p₀ p₁ loose hP).isEmbedding.metrizableSpace

omit [TopologicalSpace B] [TopologicalSpace Y] in
theorem size [Nonempty B] (h : #Y = 𝔠) : #(Space B p₀ p₁ loose) = max #B 𝔠 := by
  apply le_antisymm
  · have hs : Surjective (fun a : B × Y ↦ copy B p₀ p₁ loose a.1 a.2) := by
      intro x
      obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
      exact ⟨(b, y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_prod, lift_uzero, h, lift_continuum]
    exact (mul_le_mul' (le_max_left _ _) (le_max_right _ _)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  · refine max_le (mk_le_of_injective (injective_base B p₀ p₁ loose)) ?_
    simpa [h] using lift_mk_le_lift_mk_of_injective
      (injective_copy B p₀ p₁ loose (Classical.arbitrary B))

omit [TopologicalSpace B] [TopologicalSpace Y] in
theorem size_le_two_pow_c [Nonempty B] (hY : #Y ≤ 2 ^ 𝔠) :
    (#B = 2 ^ 𝔠 → #(Space B p₀ p₁ loose) = 2 ^ 𝔠) ∧
    (#B ≤ 2 ^ 𝔠 → #(Space B p₀ p₁ loose) ≤ 2 ^ 𝔠) ∧
    (#(Space B p₀ p₁ loose) ≤ 2 ^ 𝔠 → #B ≤ 2 ^ 𝔠) ∧
    (#(Space B p₀ p₁ loose) ≤ 𝔠 → #B ≤ 𝔠) := by
  have hbase : #B ≤ #(Space B p₀ p₁ loose) :=
    mk_le_of_injective (injective_base B p₀ p₁ loose)
  have hle (hB : #B ≤ 2 ^ 𝔠) : #(Space B p₀ p₁ loose) ≤ 2 ^ 𝔠 := by
    have hs : Surjective (fun a : B × Y ↦ copy B p₀ p₁ loose a.1 a.2) := by
      intro x
      obtain ⟨b, y, rfl⟩ := exists_copy B p₀ p₁ loose x
      exact ⟨(b, y), rfl⟩
    refine (mk_le_of_surjective hs).trans ?_
    simp only [mk_prod, lift_uzero]
    have hY' : lift #Y ≤ 2 ^ 𝔠 := by
      simpa only [lift_power, lift_ofNat, lift_continuum] using lift_le.mpr hY
    exact (mul_le_mul' hB hY').trans_eq
      (mul_eq_self (aleph0_le_continuum.trans (cantor _).le))
  exact ⟨fun hB ↦ le_antisymm (hle hB.le) (hB ▸ hbase), hle,
    fun h ↦ hbase.trans h, fun h ↦ hbase.trans h⟩

end Topology

/-! ### Frame-level transfers and `MetricBridge` instantiations -/

section Frame

open LiphamBouquet PortBouquet

variable {J : Type} {U : Ultrafilter J}
variable {Y : Type} [TopologicalSpace Y] (F : IndexedFrame U Y)

/-- A chosen shared port distinct from `LiphamBouquet.port F`. -/
def secondPort : Other (port F) := by
  have hn : {i | i ≠ LiphamBouquet.index U} ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
  let j := (U.nonempty_of_mem hn).choose
  have hj : j ≠ LiphamBouquet.index U := (U.nonempty_of_mem hn).choose_spec
  exact ⟨⟨F.a j, mem_range_self j⟩, fun e ↦ hj (F.inj (congrArg Subtype.val e))⟩

/-- Nondiscrete-label bouquet over a frame `F`, parameterized by `loose : Bool`. -/
abbrev Over (loose : Bool) (B : Type*) := Space B (port F) (secondPort F) loose

variable (loose : Bool) (B : Type*) [TopologicalSpace B]

theorem frame_biconnected [Nonempty B] [TotallyDisconnectedSpace B]
    [PreconnectedSpace Y] :
    BiconnectedSpace (Over F loose B) := by
  have hn : {i | i ≠ LiphamBouquet.index U} ∈ U := Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
  apply biconnected B (port F) (secondPort F) loose F.closed
  intro A D hA hD ha hd
  obtain ⟨i, hi, h₁, h₂⟩ := U.nonempty_of_mem
    (U.inter_mem hn (U.inter_mem (F.large hA ha) (F.large hD hd)))
  exact ⟨F.a i, ⟨h₁, h₂⟩, mem_range_self _, fun e ↦ hi (F.inj e)⟩

theorem frame_countableDispersion [Countable J] [TotallyDisconnectedSpace B] :
    HasCountableDispersionSet (Over F loose B) := by
  let p := port F
  let : Countable (range F.a) := (countable_range F.a).to_subtype
  have hinj : Injective (fun z : Other p ↦ z.point) := by
    rintro ⟨x, _⟩ ⟨y, _⟩ (h : x = y); subst y; rfl
  let : Countable (Other p) := hinj.countable
  refine ⟨range (shared B p (secondPort F) loose), countable_range _, ?_⟩
  intro C hs hc
  have hsub : (project B p (secondPort F) loose '' C).Subsingleton := by
    by_contra hn
    have h := F.large (hc.image _ (continuous_project B p (secondPort F) loose).continuousOn) hn
    have he : {i | i ≠ LiphamBouquet.index U} ∈ U :=
      Ultrafilter.compl_mem_iff_notMem.mpr (F.free _)
    obtain ⟨i, hi, x, hx, hp⟩ := U.nonempty_of_mem (U.inter_mem he h)
    let z : Other p := ⟨⟨_, mem_range_self i⟩, fun e ↦ hi (F.inj (congrArg Subtype.val e))⟩
    exact hs hx ⟨z, (eq_shared_of_project_eq B p (secondPort F) loose z hp).symm⟩
  intro x hx y hy
  exact isTotallyDisconnected_fiber B p (secondPort F) loose F.closed
    (project B p (secondPort F) loose x) C
    (fun _ hz ↦ hsub (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)) hc hx hy

theorem frame_second_decorated [T1Space Y] (R : FanDecoration.Row F) [Nonempty B] :
    ¬IsMeagre (univ : Set (Over (FanDecoration.frame R) loose B)) := by
  open BiconnectedBridge FanDecoration in
  let b := Classical.arbitrary B
  let p₀' := port (FanDecoration.frame R)
  let p₁' := secondPort (FanDecoration.frame R)
  let f : Z → Over (FanDecoration.frame R) loose B :=
    copy B p₀' p₁' loose b ∘ ApexWedge.right
  have hf : Continuous f := (continuous_copy B p₀' p₁' loose b).comp ApexWedge.continuous_right
  let g : ↥(marksᶜ : Set Z) → Over (FanDecoration.frame R) loose B := f ∘ Subtype.val
  have hg : IsOpenMap g := by
    intro U hu
    rw [show g = copy B p₀' p₁' loose b ∘ (ApexWedge.right ∘ Subtype.val) from rfl,
      image_comp, image_comp]
    apply open_copy B p₀' p₁' loose b
    · apply open_right R ((closed_marks _ Subset.rfl).isOpen_compl.isOpenMap_subtypeVal U hu)
      rintro _ ⟨z, _, rfl⟩
      exact z.property
    · rintro _ ⟨_, ⟨z, _, rfl⟩, rfl⟩ ⟨i, hi⟩
      obtain ⟨k, _, hk⟩ := (ApexWedge.cross Subtype.val_injective (F.a i) z.val).mp hi
      exact z.property (hk ▸ k.property)
  intro h
  have hm := h.preimage_of_isOpenMap (hf.comp continuous_subtypeVal) hg
  rw [preimage_univ] at hm
  have he := IsInducing.subtypeVal.isMeagre_image hm
  rw [image_univ, Subtype.range_coe] at he
  exact not_isMeagre_of_isOpen (closed_marks _ Subset.rfl).isOpen_compl ⟨p, foot⟩ he

end Frame

end SharpBouquet

/-! ### Concrete operators over `MetricBridge` -/

namespace MetricBridge
open FanBridgeTree BiconnectedBridge FanTests PrunedFan LiphamBouquet SharpBouquet

section GeneralSharp

variable {A : Type} [FanTests.System A] [Infinite A] [Scale A]

/-- First-countable / loose nondiscrete bouquet over the plain metric bridge tree. -/
abbrev PlainOver (loose : Bool) (B : Type*) := Over (ports (A := A)) loose B

/-- First-countable / loose nondiscrete bouquet over the decorated metric bridge tree. -/
abbrev ExtraOver (loose : Bool) (B : Type*) :=
  Over (FanDecoration.frame (row (A := A))) loose B

variable (loose : Bool) (B : Type*) [TopologicalSpace B]

omit [Scale A] in
theorem sharpPlain_t1 [T1Space B] : T1Space (PlainOver (A := A) loose B) :=
  SharpBouquet.t1Space B _ _ loose (ports (A := A)).closed

theorem sharpExtra_t1 [T1Space B] : T1Space (ExtraOver (A := A) loose B) :=
  SharpBouquet.t1Space B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_t2 [T2Space B] : T2Space (PlainOver (A := A) loose B) :=
  SharpBouquet.t2Space B _ _ loose (ports (A := A)).closed

theorem sharpExtra_t2 [T2Space B] : T2Space (ExtraOver (A := A) loose B) := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.t2Space B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_para [ParacompactSpace B] [T2Space B] :
    ParacompactSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.paracompactSpace B _ _ loose (ports (A := A)).closed

theorem sharpExtra_para [ParacompactSpace B] [T2Space B] :
    ParacompactSpace (ExtraOver (A := A) loose B) := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.paracompactSpace B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_normal [ParacompactSpace B] [T2Space B] :
    NormalSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.normalSpace B _ _ loose (ports (A := A)).closed

theorem sharpExtra_normal [ParacompactSpace B] [T2Space B] :
    NormalSpace (ExtraOver (A := A) loose B) := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.normalSpace B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_complete :
    CompletelyNormalSpace B ↔ CompletelyNormalSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.completelyNormal_iff B _ _ loose (ports (A := A)).closed

theorem sharpExtra_complete :
    CompletelyNormalSpace B ↔ CompletelyNormalSpace (ExtraOver (A := A) loose B) := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.completelyNormal_iff B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_perfect :
    PerfectlyNormalSpace B ↔ PerfectlyNormalSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.perfectlyNormal_iff B _ _ loose (ports (A := A)).closed

theorem sharpExtra_perfect :
    PerfectlyNormalSpace B ↔ PerfectlyNormalSpace (ExtraOver (A := A) loose B) := by
  let : T2Space (FanDecoration.Space (row (A := A))) := inferInstance
  exact SharpBouquet.perfectlyNormal_iff B _ _ loose (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem sharpPlain_first :
    FirstCountableTopology B ↔ FirstCountableTopology (PlainOver (A := A) false B) :=
  SharpBouquet.firstCountable_iff B _ _ (ports (A := A)).closed

theorem sharpExtra_first :
    FirstCountableTopology B ↔ FirstCountableTopology (ExtraOver (A := A) false B) :=
  SharpBouquet.firstCountable_iff B _ _ (FanDecoration.frame (row (A := A))).closed

omit [Scale A] in
theorem loosePlain_frechet [Nonempty B] [FirstCountableTopology B] :
    FrechetUrysohnSpace (PlainOver (A := A) true B) :=
  SharpBouquet.frechet_loose B _ _ (ports (A := A)).closed

theorem looseExtra_frechet [Nonempty B] [FirstCountableTopology B] :
    FrechetUrysohnSpace (ExtraOver (A := A) true B) :=
  SharpBouquet.frechet_loose B _ _ (FanDecoration.frame (row (A := A))).closed

theorem loosePlain_notFirst [Infinite B] :
    ¬FirstCountableTopology (PlainOver (A := A) true B) := by
  apply SharpBouquet.notFirst_loose B _ _ (ports (A := A)).closed
  intro V hV hq
  obtain ⟨y, hyV, _, hna⟩ := higher hV hq
  refine ⟨y, hyV, ?_⟩
  rintro ⟨i, hi⟩
  exact hna ⟨i, congrArg Subtype.val hi⟩

theorem looseExtra_notFirst [Infinite B] :
    ¬FirstCountableTopology (ExtraOver (A := A) true B) := by
  let : RegularSpace (FanDecoration.Space (row (A := A))) := inferInstance
  apply SharpBouquet.notFirst_loose B _ _ (FanDecoration.frame (row (A := A))).closed
  intro V hV hq
  obtain ⟨i, hi⟩ := (secondPort (FanDecoration.frame (row (A := A)))).point.property
  have hpre : (ports (A := A)).a i ∈ ApexWedge.left ⁻¹' V := by
    change ApexWedge.left ((ports (A := A)).a i) ∈ V
    have heq : ApexWedge.left ((ports (A := A)).a i) =
        (secondPort (FanDecoration.frame (row (A := A)))).point.val := hi
    rwa [heq]
  obtain ⟨y, hyV, _, hna⟩ := higher (hV.preimage ApexWedge.continuous_left) hpre
  refine ⟨ApexWedge.left y, hyV, ?_⟩
  rintro ⟨j, hj⟩
  exact hna ⟨j, congrArg Subtype.val (ApexWedge.left.inj hj)⟩

omit [Scale A] in
theorem sharpPlain_notMetrizable (h : ¬MetrizableSpace B) :
    ¬MetrizableSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.notMetrizable B _ _ loose (ports (A := A)).closed h

theorem sharpExtra_notMetrizable (h : ¬MetrizableSpace B) :
    ¬MetrizableSpace (ExtraOver (A := A) loose B) :=
  SharpBouquet.notMetrizable B _ _ loose (FanDecoration.frame (row (A := A))).closed h

omit [Scale A] in
theorem sharpPlain_notLindelof [Nonempty B] :
    ¬LindelofSpace (PlainOver (A := A) loose B) := by
  intro h
  exact notLindelof (LindelofSpace.of_continuous_surjective
    (continuous_project B (port (ports (A := A))) (secondPort (ports (A := A))) loose)
    (fun y ↦ ⟨_, project_copy B (port (ports (A := A))) (secondPort (ports (A := A))) loose
      (Classical.arbitrary B) y⟩))

theorem sharpExtra_notLindelof [Nonempty B] :
    ¬LindelofSpace (ExtraOver (A := A) loose B) := by
  intro h
  let F := FanDecoration.frame (row (A := A))
  apply notLindelof (A := A)
  apply LindelofSpace.of_continuous_surjective
    ((FanDecoration.continuous_fold (row (A := A))).comp
      (continuous_project B (port F) (secondPort F) loose))
  intro y
  refine ⟨copy B (port F) (secondPort F) loose (Classical.arbitrary B) (ApexWedge.left y), ?_⟩
  rw [Function.comp_apply, project_copy]
  rfl

theorem sharpPlain_noPoint [Nonempty B] :
    ¬HasDispersionPoint (PlainOver (A := A) loose B) :=
  noPoint (embedding_copy B (port (ports (A := A))) (secondPort (ports (A := A))) loose
    (Classical.arbitrary B))

theorem sharpExtra_noPoint [Nonempty B] :
    ¬HasDispersionPoint (ExtraOver (A := A) loose B) :=
  let F := FanDecoration.frame (row (A := A))
  noPoint ((embedding_copy B (port F) (secondPort F) loose (Classical.arbitrary B)).comp
    (FanDecoration.leftClosed (row (A := A))).isEmbedding)

theorem sharpPlain_notSD [Nonempty B] :
    ¬SequentiallyDiscreteSpace (PlainOver (A := A) loose B) :=
  SharpBouquet.notSD B (port (ports (A := A))) (secondPort (ports (A := A))) loose
    not_sequentiallyDiscrete_model

theorem sharpExtra_notSD [Nonempty B] :
    ¬SequentiallyDiscreteSpace (ExtraOver (A := A) loose B) := by
  intro h
  let F := FanDecoration.frame (row (A := A))
  have he := (embedding_copy B (port F) (secondPort F) loose (Classical.arbitrary B)).comp
    (FanDecoration.leftClosed (row (A := A))).isEmbedding
  apply not_sequentiallyDiscrete_model (A := A)
  refine ⟨fun u x hu ↦ ?_⟩
  exact (h.eventually_eq_of_tendsto _ _ ((he.continuous.tendsto x).comp hu)).mono
    fun _ e ↦ he.injective e

end GeneralSharp

/-- First-countable nondiscrete bouquet over the countable metric bridge tree. -/
abbrev SharpCountablePlain (B : Type*) := PlainOver (A := ℕ) false B
/-- First-countable nondiscrete bouquet over the decorated countable metric bridge tree. -/
abbrev SharpCountableExtra (B : Type*) := ExtraOver (A := ℕ) false B
/-- First-countable nondiscrete bouquet over the uniform metric bridge tree. -/
abbrev SharpUniformPlain (B : Type*) := PlainOver (A := SequentialBridge.I) false B
/-- First-countable nondiscrete bouquet over the decorated uniform metric bridge tree. -/
abbrev SharpUniformExtra (B : Type*) := ExtraOver (A := SequentialBridge.I) false B

/-- Non-first-countable Fréchet–Urysohn bouquet over the countable metric bridge tree. -/
abbrev LooseCountablePlain (B : Type*) := PlainOver (A := ℕ) true B
/-- Non-first-countable Fréchet–Urysohn bouquet over the decorated countable bridge tree. -/
abbrev LooseCountableExtra (B : Type*) := ExtraOver (A := ℕ) true B
/-- Non-first-countable Fréchet–Urysohn bouquet over the uniform metric bridge tree. -/
abbrev LooseUniformPlain (B : Type*) := PlainOver (A := SequentialBridge.I) true B
/-- Non-first-countable Fréchet–Urysohn bouquet over the decorated uniform bridge tree. -/
abbrev LooseUniformExtra (B : Type*) := ExtraOver (A := SequentialBridge.I) true B

theorem sharpUniformPlain_noCountable (loose : Bool) (B : Type*) [TopologicalSpace B]
    [Nonempty B] :
    ¬HasCountableDispersionSet (PlainOver (A := SequentialBridge.I) loose B) :=
  SharpBouquet.noCountable B _ _ loose noCountable

theorem sharpUniformExtra_noCountable (loose : Bool) (B : Type*) [TopologicalSpace B]
    [Nonempty B] :
    ¬HasCountableDispersionSet (ExtraOver (A := SequentialBridge.I) loose B) := by
  intro hd
  obtain ⟨D, hc, ht⟩ := hd.exists_set
  let F := FanDecoration.frame uRow
  let f : Uniform → ExtraOver (A := SequentialBridge.I) loose B :=
    copy B (port F) (secondPort F) loose (Classical.arbitrary B) ∘ ApexWedge.left
  have he : IsEmbedding f :=
    (embedding_copy B (port F) (secondPort F) loose (Classical.arbitrary B)).comp
      (FanDecoration.leftClosed uRow).isEmbedding
  apply noCountable
  refine ⟨f ⁻¹' D, hc.preimage he.injective, ?_⟩
  intro C hs hC x hx y hy
  exact he.injective (ht _ (image_subset_iff.mpr hs) (hC.image _ he.continuous.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

end MetricBridge

end TopologyByExample



