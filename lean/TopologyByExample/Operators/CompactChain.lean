/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Countable end-to-end chain of a compact Hausdorff space

Given a compact Hausdorff space `X` with two distinct points `a ≠ b`, the countable chain
`CompactChain.Space hab` is the quotient of `ℕ × X` identifying `(n, b)` with `(n + 1, a)`
for every `n : ℕ`.

It is a locally compact, non-compact, σ-compact, normal Hausdorff space that preserves
separability, connectedness, local connectedness, sequential discreteness, `ContainsBetaNat`,
cardinality (for infinite `X`), and failure of the countable chain condition, while embedding
`X \ {a, b}` as an open subspace.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.CompactChain

/-- Equivalence relation on `ℕ × X` identifying `(n, b)` with `(n + 1, a)`. -/
def rel {X : Type} {a b : X} (hab : a ≠ b) : Setoid (ℕ × X) where
  r p q :=
    p = q ∨ (p.2 = b ∧ q.1 = p.1 + 1 ∧ q.2 = a) ∨ (q.2 = b ∧ p.1 = q.1 + 1 ∧ p.2 = a)
  iseqv := by
    refine ⟨fun _ ↦ Or.inl rfl, fun h ↦ ?_, fun h1 h2 ↦ ?_⟩
    · rcases h with rfl | h | h
      · exact Or.inl rfl
      · exact Or.inr (Or.inr h)
      · exact Or.inr (Or.inl h)
    · rcases h1 with rfl | ⟨hpb, hq1, hqa⟩ | ⟨hqb, hp1, hpa⟩
      · exact h2
      · rcases h2 with rfl | ⟨hqb, _, _⟩ | ⟨hrb, hqr, _⟩
        · exact Or.inr (Or.inl ⟨hpb, hq1, hqa⟩)
        · exact (hab (hqa.symm.trans hqb)).elim
        · left; exact Prod.ext (Nat.succ.inj (hq1.symm.trans hqr)) (hpb.trans hrb.symm)
      · rcases h2 with rfl | ⟨_, hr1, hra⟩ | ⟨_, _, hqa⟩
        · exact Or.inr (Or.inr ⟨hqb, hp1, hpa⟩)
        · left; exact Prod.ext (hp1.trans hr1.symm) (hpa.trans hra.symm)
        · exact (hab (hqa.symm.trans hqb)).elim

/-- Countable end-to-end chain of copies of `X` glued along `(n, b) ~ (n + 1, a)`. -/
def Space {X : Type} {a b : X} (hab : a ≠ b) : Type := Quotient (rel hab)

instance instTopologicalSpace {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b) :
    TopologicalSpace (Space hab) :=
  inferInstanceAs (TopologicalSpace (Quotient (rel hab)))

/-- Quotient map `ℕ × X → Space hab`. -/
def mkQ {X : Type} {a b : X} (hab : a ≠ b) (p : ℕ × X) : Space hab :=
  Quotient.mk (rel hab) p

/-- Inclusion of the `n`-th copy of `X` into `Space hab`. -/
def link {X : Type} {a b : X} (hab : a ≠ b) (n : ℕ) (x : X) : Space hab :=
  mkQ hab (n, x)

instance instNonempty {X : Type} {a b : X} (hab : a ≠ b) : Nonempty (Space hab) :=
  ⟨link hab 0 a⟩

theorem isQuotientMap_mkQ {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b) :
    IsQuotientMap (mkQ hab) := by
  let : Setoid (ℕ × X) := rel hab
  exact isQuotientMap_quotient_mk'

theorem continuous_mkQ {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b) :
    Continuous (mkQ hab) :=
  (isQuotientMap_mkQ hab).continuous

theorem mkQ_surjective {X : Type} {a b : X} (hab : a ≠ b) :
    Function.Surjective (mkQ hab) :=
  Quotient.mk_surjective

theorem mkQ_eq_iff {X : Type} {a b : X} (hab : a ≠ b) {p q : ℕ × X} :
    mkQ hab p = mkQ hab q ↔
      p = q ∨ (p.2 = b ∧ q.1 = p.1 + 1 ∧ q.2 = a) ∨ (q.2 = b ∧ p.1 = q.1 + 1 ∧ p.2 = a) :=
  Quotient.eq

theorem link_injective {X : Type} {a b : X} (hab : a ≠ b) (n : ℕ) :
    Function.Injective (link hab n) := by
  intro x y h
  rcases (mkQ_eq_iff hab).mp h with heq | ⟨_, h1, _⟩ | ⟨_, h1, _⟩
  · exact congrArg Prod.snd heq
  · omega
  · omega

theorem link_glue {X : Type} {a b : X} (hab : a ≠ b) (n : ℕ) :
    link hab n b = link hab (n + 1) a :=
  Quotient.sound (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))

theorem continuous_link {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b) (n : ℕ) :
    Continuous (link hab n) :=
  (continuous_mkQ hab).comp (continuous_const.prodMk continuous_id)

theorem isOpen_iff {X : Type} [TopologicalSpace X] {a b : X} {hab : a ≠ b}
    {U : Set (Space hab)} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (link hab n ⁻¹' U) := by
  rw [← (isQuotientMap_mkQ hab).isOpen_preimage, isOpen_prod_iff]
  constructor
  · intro h n
    rw [isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨u, v, _, hvo, hnu, hxv, huv⟩ := h n x hx
    exact Filter.mem_of_superset (hvo.mem_nhds hxv) fun y hy ↦ huv ⟨hnu, hy⟩
  · intro h n x hx
    refine ⟨{n}, link hab n ⁻¹' U, isOpen_discrete _, h n, rfl, hx, ?_⟩
    rintro ⟨m, y⟩ ⟨hm, hy⟩
    have hmn : m = n := mem_singleton_iff.mp hm
    subst hmn
    exact hy

theorem isClosed_iff {X : Type} [TopologicalSpace X] {a b : X} {hab : a ≠ b}
    {C : Set (Space hab)} :
    IsClosed C ↔ ∀ n : ℕ, IsClosed (link hab n ⁻¹' C) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem isClosedEmbedding_link {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (n : ℕ) :
    IsClosedEmbedding (link hab n) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_link hab n) (link_injective hab n) fun C hCc ↦ ?_
  rw [isClosed_iff]
  intro m
  by_cases hmn : m = n
  · subst hmn
    rwa [preimage_image_eq C (link_injective hab m)]
  · by_cases h1 : m = n + 1
    · subst h1
      by_cases hbC : b ∈ C
      · have heq : link hab (n + 1) ⁻¹' (link hab n '' C) = {a} := by
          ext x
          simp only [mem_preimage, mem_image, mem_singleton_iff]
          constructor
          · rintro ⟨y, _, hy⟩
            rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, _, hxa⟩ | ⟨_, hne, _⟩
            · exact (hmn (congrArg Prod.fst h).symm).elim
            · exact hxa
            · omega
          · rintro rfl
            exact ⟨b, hbC, link_glue hab n⟩
        rw [heq]; exact isClosed_singleton
      · have heq : link hab (n + 1) ⁻¹' (link hab n '' C) = ∅ := by
          ext x
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro y hyC hy
          rcases (mkQ_eq_iff hab).mp hy with h | ⟨hyb, _, _⟩ | ⟨_, hne, _⟩
          · exact hmn (congrArg Prod.fst h).symm
          · exact hbC (hyb ▸ hyC)
          · omega
        rw [heq]; exact isClosed_empty
    · by_cases h2 : n = m + 1
      · subst h2
        by_cases haC : a ∈ C
        · have heq : link hab m ⁻¹' (link hab (m + 1) '' C) = {b} := by
            ext x
            simp only [mem_preimage, mem_image, mem_singleton_iff]
            constructor
            · rintro ⟨y, _, hy⟩
              rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
              · exact (hmn (congrArg Prod.fst h).symm).elim
              · omega
              · exact hxb
            · rintro rfl
              exact ⟨a, haC, (link_glue hab m).symm⟩
          rw [heq]; exact isClosed_singleton
        · have heq : link hab m ⁻¹' (link hab (m + 1) '' C) = ∅ := by
            ext x
            simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
            intro y hyC hy
            rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, _, hya⟩
            · exact hmn (congrArg Prod.fst h).symm
            · omega
            · exact haC (hya ▸ hyC)
          rw [heq]; exact isClosed_empty
      · have heq : link hab m ⁻¹' (link hab n '' C) = ∅ := by
          ext x
          simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
          intro y _ hy
          rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, hne, _⟩
          · exact hmn (congrArg Prod.fst h).symm
          · exact h1 hne
          · exact h2 hne
        rw [heq]; exact isClosed_empty

/-- Open subset lying strictly inside the `n`-th link (away from its glued endpoints). -/
theorem isOpen_link_image {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b)
    (n : ℕ) {U : Set X} (hUo : IsOpen U) (ha : n = 0 ∨ a ∉ U) (hb : b ∉ U) :
    IsOpen (link hab n '' U) := by
  rw [isOpen_iff]
  intro m
  by_cases hmn : m = n
  · subst hmn
    rwa [preimage_image_eq U (link_injective hab m)]
  · have heq : link hab m ⁻¹' (link hab n '' U) = ∅ := by
      ext x
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y hyU hy
      rcases (mkQ_eq_iff hab).mp hy with h | ⟨hyb, _, _⟩ | ⟨_, hne, hya⟩
      · exact hmn (congrArg Prod.fst h).symm
      · exact hb (hyb ▸ hyU)
      · rcases ha with rfl | ha'
        · omega
        · exact ha' (hya ▸ hyU)
    rw [heq]; exact isOpen_empty

/-- Open subset around the glued point `link hab n b = link hab (n + 1) a`. -/
theorem isOpen_glue_union {X : Type} [TopologicalSpace X] {a b : X} (hab : a ≠ b)
    (n : ℕ) {U V : Set X} (hUo : IsOpen U) (hVo : IsOpen V)
    (haU : n = 0 ∨ a ∉ U) (hbV : b ∉ V) (hbU : b ∈ U) (haV : a ∈ V) :
    IsOpen (link hab n '' U ∪ link hab (n + 1) '' V) := by
  rw [isOpen_iff]
  intro m
  by_cases h1 : m = n
  · subst h1
    have heq : link hab m ⁻¹' (link hab m '' U ∪ link hab (m + 1) '' V) = U := by
      ext x
      simp only [mem_preimage, mem_union, mem_image]
      constructor
      · rintro (⟨y, hyU, hy⟩ | ⟨y, hyV, hy⟩)
        · exact (link_injective hab m hy) ▸ hyU
        · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · dsimp at hxb; exact hxb.symm ▸ hbU
      · intro hxU; exact Or.inl ⟨x, hxU, rfl⟩
    rw [heq]; exact hUo
  · by_cases h2 : m = n + 1
    · subst h2
      have heq : link hab (n + 1) ⁻¹' (link hab n '' U ∪ link hab (n + 1) '' V) = V := by
        ext x
        simp only [mem_preimage, mem_union, mem_image]
        constructor
        · rintro (⟨y, hyU, hy⟩ | ⟨y, hyV, hy⟩)
          · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, _, hxa⟩ | ⟨_, hne, _⟩
            · have := congrArg Prod.fst h; omega
            · dsimp at hxa; exact hxa.symm ▸ haV
            · omega
          · exact (link_injective hab (n + 1) hy) ▸ hyV
        · intro hxV; exact Or.inr ⟨x, hxV, rfl⟩
      rw [heq]; exact hVo
    · have heq : link hab m ⁻¹' (link hab n '' U ∪ link hab (n + 1) '' V) = ∅ := by
        ext x
        simp only [mem_preimage, mem_union, mem_image, mem_empty_iff_false, iff_false, not_or,
          not_exists, not_and]
        refine ⟨fun y hyU hy ↦ ?_, fun y hyV hy ↦ ?_⟩
        · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, hne, hya⟩
          · exact h1 (congrArg Prod.fst h).symm
          · exact h2 hne
          · rcases haU with rfl | ha'
            · omega
            · exact ha' (hya ▸ hyU)
        · rcases (mkQ_eq_iff hab).mp hy with h | ⟨hyb, _, _⟩ | ⟨_, hne, _⟩
          · exact h2 (congrArg Prod.fst h).symm
          · exact hbV (hyb ▸ hyV)
          · exact h1 (Nat.succ.inj hne).symm
      rw [heq]; exact isOpen_empty

/-- Open embedding of `X \ {a, b}` into `Space hab` via link `0`. -/
theorem isOpenEmbedding_link_compl {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) :
    IsOpenEmbedding (fun p : {x : X // x ≠ a ∧ x ≠ b} ↦ link hab 0 p.val) := by
  let f : {x : X // x ≠ a ∧ x ≠ b} → Space hab := fun p ↦ link hab 0 p.val
  have hcont : Continuous f := (continuous_link hab 0).comp continuous_subtypeVal
  have hinj : Function.Injective f := fun p q h ↦ Subtype.ext (link_injective hab 0 h)
  have hopen : IsOpenMap f := by
    intro U hUo
    have hSo : IsOpen ({x : X | x ≠ a ∧ x ≠ b}) := isOpen_ne.inter isOpen_ne
    have hV : IsOpen (Subtype.val '' U) := hSo.isOpenMap_subtypeVal U hUo
    have heq : f '' U = link hab 0 '' (Subtype.val '' U) := by
      ext q; simp [f, image_image]
    rw [heq]
    exact isOpen_link_image hab 0 hV (Or.inl rfl) (fun ⟨p, _, hp⟩ ↦ p.property.2 hp)
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopen

private theorem exists_canonical {X : Type} {a b : X} (hab : a ≠ b) (q : Space hab) :
    ∃ (n : ℕ) (x : X), link hab n x = q ∧ (n = 0 ∨ x ≠ a) := by
  obtain ⟨⟨n, x⟩, rfl⟩ := mkQ_surjective hab q
  cases n with
  | zero => exact ⟨0, x, rfl, Or.inl rfl⟩
  | succ m =>
    by_cases hxa : x = a
    · subst hxa
      exact ⟨m, b, link_glue hab m, Or.inr hab.symm⟩
    · exact ⟨m + 1, x, rfl, Or.inr hxa⟩

private theorem link_image_disjoint_same {X : Type} {a b : X} (hab : a ≠ b)
    {n : ℕ} {U V : Set X} (hUV : Disjoint U V) :
    Disjoint (link hab n '' U) (link hab n '' V) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hxU, rfl⟩ ⟨y, hyV, hy⟩
  exact disjoint_left.mp hUV hxU ((link_injective hab n hy) ▸ hyV)

private theorem sep_canonical_lt {X : Type} [TopologicalSpace X] [T2Space X]
    {a b : X} (hab : a ≠ b) {n₁ n₂ : ℕ} {x₁ x₂ : X}
    (hlt : n₁ < n₂) (hc1 : n₁ = 0 ∨ x₁ ≠ a) (hc2 : x₂ ≠ a) :
    ∃ U V : Set (Space hab), IsOpen U ∧ IsOpen V ∧
      link hab n₁ x₁ ∈ U ∧ link hab n₂ x₂ ∈ V ∧ Disjoint U V := by
  have hna : IsOpen ({a}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hnb : IsOpen ({b}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  by_cases hx1b : x₁ = b
  · subst x₁
    by_cases hstep : n₂ = n₁ + 1
    · subst hstep
      obtain ⟨V₁, V₂, hV₁o, hV₂o, haV₁, hx2V₂, hV12⟩ := t2_separation hc2.symm
      let U₁ : Set X := ({a}ᶜ : Set X)
      let V₁' : Set X := V₁ \ {b}
      have hW₁o : IsOpen (link hab n₁ '' U₁ ∪ link hab (n₁ + 1) '' V₁') :=
        isOpen_glue_union hab n₁ hna (hV₁o.sdiff isClosed_singleton)
          (Or.inr fun h ↦ h rfl) (fun h ↦ h.2 rfl) hab.symm ⟨haV₁, hab⟩
      by_cases hx2b : x₂ = b
      · subst x₂
        let V₂' : Set X := V₂ \ {a}
        have hW₂o : IsOpen (link hab (n₁ + 1) '' V₂' ∪ link hab (n₁ + 2) '' ({b}ᶜ)) :=
          isOpen_glue_union hab (n₁ + 1) (hV₂o.sdiff isClosed_singleton) hnb
            (Or.inr fun h ↦ h.2 rfl) (fun h ↦ h rfl) ⟨hx2V₂, hab.symm⟩ hab
        refine ⟨_, _, hW₁o, hW₂o, Or.inl ⟨b, hab.symm, rfl⟩,
          Or.inl ⟨b, ⟨hx2V₂, hab.symm⟩, rfl⟩, ?_⟩
        refine Disjoint.union_left (Disjoint.union_right ?_ ?_) (Disjoint.union_right ?_ ?_)
        · rw [Set.disjoint_left]
          rintro _ ⟨x, _, rfl⟩ ⟨y, hyV, hy⟩
          rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, _, hya⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · exact hyV.2 hya
        · rw [Set.disjoint_left]
          rintro _ ⟨x, _, rfl⟩ ⟨y, _, hy⟩
          rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, hne, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · omega
        · exact link_image_disjoint_same hab (hV12.mono sdiff_subset sdiff_subset)
        · rw [Set.disjoint_left]
          rintro _ ⟨x, hxV, rfl⟩ ⟨y, _, hy⟩
          rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · exact hxV.2 hxb
      · let V₂' : Set X := V₂ ∩ ({a}ᶜ ∩ {b}ᶜ)
        have hW₂o : IsOpen (link hab (n₁ + 1) '' V₂') :=
          isOpen_link_image hab (n₁ + 1) (hV₂o.inter (hna.inter hnb))
            (Or.inr fun h ↦ h.2.1 rfl) (fun h ↦ h.2.2 rfl)
        refine ⟨_, _, hW₁o, hW₂o, Or.inl ⟨b, hab.symm, rfl⟩,
          ⟨x₂, ⟨hx2V₂, hc2, hx2b⟩, rfl⟩, ?_⟩
        refine Disjoint.union_left ?_ (link_image_disjoint_same hab
          (hV12.mono sdiff_subset inter_subset_left))
        rw [Set.disjoint_left]
        rintro _ ⟨x, _, rfl⟩ ⟨y, hyV, hy⟩
        rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, _, hya⟩
        · have := congrArg Prod.fst h; omega
        · omega
        · exact hyV.2.1 hya
    · have hW₁o : IsOpen (link hab n₁ '' ({a}ᶜ) ∪ link hab (n₁ + 1) '' ({b}ᶜ)) :=
        isOpen_glue_union hab n₁ hna hnb (Or.inr fun h ↦ h rfl) (fun h ↦ h rfl) hab.symm hab
      by_cases hx2b : x₂ = b
      · subst x₂
        have hW₂o : IsOpen (link hab n₂ '' ({a}ᶜ) ∪ link hab (n₂ + 1) '' ({b}ᶜ)) :=
          isOpen_glue_union hab n₂ hna hnb (Or.inr fun h ↦ h rfl) (fun h ↦ h rfl) hab.symm hab
        refine ⟨_, _, hW₁o, hW₂o, Or.inl ⟨b, hab.symm, rfl⟩, Or.inl ⟨b, hab.symm, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ (⟨x, _, rfl⟩ | ⟨x, hx, rfl⟩) (⟨y, _, hy⟩ | ⟨y, _, hy⟩) <;>
        · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, hne, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · first | omega | exact hx hxb
      · have hW₂o : IsOpen (link hab n₂ '' ({a}ᶜ ∩ {b}ᶜ)) :=
          isOpen_link_image hab n₂ (hna.inter hnb) (Or.inr fun h ↦ h.1 rfl) (fun h ↦ h.2 rfl)
        refine ⟨_, _, hW₁o, hW₂o, Or.inl ⟨b, hab.symm, rfl⟩, ⟨x₂, ⟨hc2, hx2b⟩, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ (⟨x, _, rfl⟩ | ⟨x, hx, rfl⟩) ⟨y, _, hy⟩ <;>
        · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, hne, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · first | omega | exact hx hxb
  · let U₁ : Set X := if n₁ = 0 then {b}ᶜ else {a}ᶜ ∩ {b}ᶜ
    have hU₁o : IsOpen U₁ := by
      dsimp only [U₁]; split_ifs
      · exact hnb
      · exact hna.inter hnb
    have hU₁a : n₁ = 0 ∨ a ∉ U₁ := by
      by_cases h0 : n₁ = 0
      · exact Or.inl h0
      · right; simp [U₁, h0]
    have hU₁b : b ∉ U₁ := by dsimp only [U₁]; split_ifs <;> simp
    have hx1U₁ : x₁ ∈ U₁ := by
      dsimp only [U₁]; split_ifs with h0
      · exact hx1b
      · exact ⟨hc1.resolve_left h0, hx1b⟩
    have hW₁o : IsOpen (link hab n₁ '' U₁) := isOpen_link_image hab n₁ hU₁o hU₁a hU₁b
    by_cases hx2b : x₂ = b
    · subst x₂
      have hW₂o : IsOpen (link hab n₂ '' ({a}ᶜ) ∪ link hab (n₂ + 1) '' ({b}ᶜ)) :=
        isOpen_glue_union hab n₂ hna hnb (Or.inr fun h ↦ h rfl) (fun h ↦ h rfl) hab.symm hab
      refine ⟨_, _, hW₁o, hW₂o, ⟨x₁, hx1U₁, rfl⟩, Or.inl ⟨b, hab.symm, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨x, hxU, rfl⟩ (⟨y, _, hy⟩ | ⟨y, _, hy⟩)
      · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
        · have := congrArg Prod.fst h; omega
        · omega
        · exact hU₁b (hxb ▸ hxU)
      · rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨_, hne, _⟩
        · have := congrArg Prod.fst h; omega
        · omega
        · omega
    · have hW₂o : IsOpen (link hab n₂ '' ({a}ᶜ ∩ {b}ᶜ)) :=
        isOpen_link_image hab n₂ (hna.inter hnb) (Or.inr fun h ↦ h.1 rfl) (fun h ↦ h.2 rfl)
      refine ⟨_, _, hW₁o, hW₂o, ⟨x₁, hx1U₁, rfl⟩, ⟨x₂, ⟨hc2, hx2b⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ ⟨x, hxU, rfl⟩ ⟨y, _, hy⟩
      rcases (mkQ_eq_iff hab).mp hy with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
      · have := congrArg Prod.fst h; omega
      · omega
      · exact hU₁b (hxb ▸ hxU)

instance instT2Space {X : Type} [TopologicalSpace X] [T2Space X]
    {a b : X} (hab : a ≠ b) : T2Space (Space hab) := by
  constructor
  intro q₁ q₂ hne
  obtain ⟨n₁, x₁, rfl, hc1⟩ := exists_canonical hab q₁
  obtain ⟨n₂, x₂, rfl, hc2⟩ := exists_canonical hab q₂
  rcases lt_trichotomy n₁ n₂ with hlt | rfl | hgt
  · exact sep_canonical_lt hab hlt hc1 (hc2.resolve_left (by omega))
  · have hxne : x₁ ≠ x₂ := fun h ↦ hne (congrArg (link hab n₁) h)
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hx₁U₁, hx₂U₂, hU12⟩ := t2_separation hxne
    have hnb : IsOpen ({b}ᶜ : Set X) := isClosed_singleton.isOpen_compl
    by_cases hx1b : x₁ = b
    · subst x₁
      have hbU₂ : b ∉ U₂ := fun h ↦ disjoint_left.mp hU12 hx₁U₁ h
      let U₁' : Set X := U₁ \ {a}
      let U₂' : Set X := if n₁ = 0 then U₂ else U₂ \ {a}
      have hW₁o : IsOpen (link hab n₁ '' U₁' ∪ link hab (n₁ + 1) '' ({b}ᶜ)) :=
        isOpen_glue_union hab n₁ (hU₁o.sdiff isClosed_singleton) hnb
          (Or.inr fun h ↦ h.2 rfl) (fun h ↦ h rfl) ⟨hx₁U₁, hab.symm⟩ hab
      have hU₂'o : IsOpen U₂' := by
        dsimp only [U₂']; split_ifs
        · exact hU₂o
        · exact hU₂o.sdiff isClosed_singleton
      have hU₂'a : n₁ = 0 ∨ a ∉ U₂' := by
        by_cases h0 : n₁ = 0
        · exact Or.inl h0
        · right; simp [U₂', h0]
      have hU₂'b : b ∉ U₂' := by
        dsimp only [U₂']; split_ifs
        · exact hbU₂
        · exact fun h ↦ hbU₂ h.1
      have hx2U₂' : x₂ ∈ U₂' := by
        dsimp only [U₂']; split_ifs with h0
        · exact hx₂U₂
        · exact ⟨hx₂U₂, hc2.resolve_left h0⟩
      have hW₂o : IsOpen (link hab n₁ '' U₂') := isOpen_link_image hab n₁ hU₂'o hU₂'a hU₂'b
      refine ⟨_, _, hW₁o, hW₂o, Or.inl ⟨b, ⟨hx₁U₁, hab.symm⟩, rfl⟩, ⟨x₂, hx2U₂', rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro _ (⟨x, hx, rfl⟩ | ⟨x, _, rfl⟩) ⟨y, hy, heq⟩
      · have hxy : x = y := link_injective hab n₁ heq.symm
        subst hxy
        exact disjoint_left.mp hU12 hx.1 (by
          dsimp only [U₂'] at hy; split_ifs at hy
          · exact hy
          · exact hy.1)
      · rcases (mkQ_eq_iff hab).mp heq with h | ⟨hyb, _, _⟩ | ⟨_, _, _⟩
        · have := congrArg Prod.fst h; omega
        · exact hU₂'b (hyb ▸ hy)
        · omega
    · by_cases hx2b : x₂ = b
      · subst x₂
        have hbU₁ : b ∉ U₁ := fun h ↦ disjoint_left.mp hU12 h hx₂U₂
        let U₂' : Set X := U₂ \ {a}
        let U₁' : Set X := if n₁ = 0 then U₁ else U₁ \ {a}
        have hW₂o : IsOpen (link hab n₁ '' U₂' ∪ link hab (n₁ + 1) '' ({b}ᶜ)) :=
          isOpen_glue_union hab n₁ (hU₂o.sdiff isClosed_singleton) hnb
            (Or.inr fun h ↦ h.2 rfl) (fun h ↦ h rfl) ⟨hx₂U₂, hab.symm⟩ hab
        have hU₁'o : IsOpen U₁' := by
          dsimp only [U₁']; split_ifs
          · exact hU₁o
          · exact hU₁o.sdiff isClosed_singleton
        have hU₁'a : n₁ = 0 ∨ a ∉ U₁' := by
          by_cases h0 : n₁ = 0
          · exact Or.inl h0
          · right; simp [U₁', h0]
        have hU₁'b : b ∉ U₁' := by
          dsimp only [U₁']; split_ifs
          · exact hbU₁
          · exact fun h ↦ hbU₁ h.1
        have hx1U₁' : x₁ ∈ U₁' := by
          dsimp only [U₁']; split_ifs with h0
          · exact hx₁U₁
          · exact ⟨hx₁U₁, hc1.resolve_left h0⟩
        have hW₁o : IsOpen (link hab n₁ '' U₁') := isOpen_link_image hab n₁ hU₁'o hU₁'a hU₁'b
        refine ⟨_, _, hW₁o, hW₂o, ⟨x₁, hx1U₁', rfl⟩, Or.inl ⟨b, ⟨hx₂U₂, hab.symm⟩, rfl⟩, ?_⟩
        rw [Set.disjoint_left]
        rintro _ ⟨x, hx, rfl⟩ (⟨y, hy, heq⟩ | ⟨y, _, heq⟩)
        · have hxy : x = y := link_injective hab n₁ heq.symm
          subst hxy
          exact disjoint_left.mp hU12 (by
            dsimp only [U₁'] at hx; split_ifs at hx
            · exact hx
            · exact hx.1) hy.1
        · rcases (mkQ_eq_iff hab).mp heq with h | ⟨_, hne, _⟩ | ⟨hxb, _, _⟩
          · have := congrArg Prod.fst h; omega
          · omega
          · exact hU₁'b (hxb ▸ hx)
      · let U₁' : Set X := if n₁ = 0 then U₁ \ {b} else U₁ \ {a, b}
        let U₂' : Set X := if n₁ = 0 then U₂ \ {b} else U₂ \ {a, b}
        have hU₁'o : IsOpen U₁' := by
          dsimp only [U₁']; split_ifs
          · exact hU₁o.sdiff isClosed_singleton
          · exact hU₁o.sdiff (isClosed_singleton.union isClosed_singleton)
        have hU₂'o : IsOpen U₂' := by
          dsimp only [U₂']; split_ifs
          · exact hU₂o.sdiff isClosed_singleton
          · exact hU₂o.sdiff (isClosed_singleton.union isClosed_singleton)
        have hU₁'a : n₁ = 0 ∨ a ∉ U₁' := by
          by_cases h0 : n₁ = 0
          · exact Or.inl h0
          · right; simp [U₁', h0]
        have hU₂'a : n₁ = 0 ∨ a ∉ U₂' := by
          by_cases h0 : n₁ = 0
          · exact Or.inl h0
          · right; simp [U₂', h0]
        have hU₁'b : b ∉ U₁' := by dsimp only [U₁']; split_ifs <;> simp
        have hU₂'b : b ∉ U₂' := by dsimp only [U₂']; split_ifs <;> simp
        have hx1U₁' : x₁ ∈ U₁' := by
          dsimp only [U₁']; split_ifs with h0
          · exact ⟨hx₁U₁, hx1b⟩
          · exact ⟨hx₁U₁, by
              rintro (rfl | rfl)
              · exact hc1.resolve_left h0 rfl
              · exact hx1b rfl⟩
        have hx2U₂' : x₂ ∈ U₂' := by
          dsimp only [U₂']; split_ifs with h0
          · exact ⟨hx₂U₂, hx2b⟩
          · exact ⟨hx₂U₂, by
              rintro (rfl | rfl)
              · exact hc2.resolve_left h0 rfl
              · exact hx2b rfl⟩
        refine ⟨link hab n₁ '' U₁', link hab n₁ '' U₂',
          isOpen_link_image hab n₁ hU₁'o hU₁'a hU₁'b,
          isOpen_link_image hab n₁ hU₂'o hU₂'a hU₂'b,
          ⟨x₁, hx1U₁', rfl⟩, ⟨x₂, hx2U₂', rfl⟩, ?_⟩
        refine link_image_disjoint_same hab (hU12.mono ?_ ?_)
        · dsimp only [U₁']; split_ifs <;> exact sdiff_subset
        · dsimp only [U₂']; split_ifs <;> exact sdiff_subset
  · obtain ⟨U, V, hUo, hVo, h2, h1, hdisj⟩ :=
      sep_canonical_lt hab hgt hc2 (hc1.resolve_left (by omega))
    exact ⟨V, U, hVo, hUo, h1, h2, hdisj.symm⟩

instance instSigmaCompactSpace {X : Type} [TopologicalSpace X] [CompactSpace X]
    {a b : X} (hab : a ≠ b) : SigmaCompactSpace (Space hab) := by
  refine ⟨⟨fun n ↦ range (link hab n), fun n ↦ ?_, ?_⟩⟩
  · dsimp only
    rw [← image_univ]
    exact isCompact_univ.image (continuous_link hab n)
  · ext q
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    obtain ⟨⟨n, x⟩, rfl⟩ := mkQ_surjective hab q
    exact ⟨n, x, rfl⟩

instance instWeaklyLocallyCompactSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {a b : X} (hab : a ≠ b) : WeaklyLocallyCompactSpace (Space hab) := by
  constructor
  intro q
  obtain ⟨n, x, rfl, hc⟩ := exists_canonical hab q
  have hcomp_n : IsCompact (range (link hab n)) := by
    rw [← image_univ]; exact isCompact_univ.image (continuous_link hab n)
  have hna : IsOpen ({a}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hnb : IsOpen ({b}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  by_cases hxb : x = b
  · subst x
    have hcomp_n1 : IsCompact (range (link hab (n + 1))) := by
      rw [← image_univ]; exact isCompact_univ.image (continuous_link hab (n + 1))
    have hWo : IsOpen (link hab n '' ({a}ᶜ) ∪ link hab (n + 1) '' ({b}ᶜ)) :=
      isOpen_glue_union hab n hna hnb (Or.inr fun h ↦ h rfl) (fun h ↦ h rfl) hab.symm hab
    refine ⟨range (link hab n) ∪ range (link hab (n + 1)), hcomp_n.union hcomp_n1, ?_⟩
    exact Filter.mem_of_superset (hWo.mem_nhds (Or.inl ⟨b, hab.symm, rfl⟩))
      (union_subset_union (image_subset_range _ _) (image_subset_range _ _))
  · let U : Set X := if n = 0 then {b}ᶜ else {a}ᶜ ∩ {b}ᶜ
    have hUo : IsOpen U := by
      dsimp only [U]; split_ifs
      · exact hnb
      · exact hna.inter hnb
    have hUa : n = 0 ∨ a ∉ U := by
      by_cases h0 : n = 0
      · exact Or.inl h0
      · right; simp [U, h0]
    have hUb : b ∉ U := by dsimp only [U]; split_ifs <;> simp
    have hxU : x ∈ U := by
      dsimp only [U]; split_ifs with h0
      · exact hxb
      · exact ⟨hc.resolve_left h0, hxb⟩
    have hWo : IsOpen (link hab n '' U) := isOpen_link_image hab n hUo hUa hUb
    exact ⟨range (link hab n), hcomp_n,
      Filter.mem_of_superset (hWo.mem_nhds ⟨x, hxU, rfl⟩) (image_subset_range _ _)⟩

instance instLocallyCompactSpace {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {a b : X} (hab : a ≠ b) : LocallyCompactSpace (Space hab) :=
  inferInstance

theorem not_compactSpace {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) : ¬CompactSpace (Space hab) := by
  intro hc
  let U : ℕ → Set (Space hab) := fun N ↦ {q | ∀ n x, link hab n x = q → n < N}
  have hUo : ∀ N, IsOpen (U N) := fun N ↦ by
    rw [isOpen_iff]
    intro m
    by_cases hlt : m + 1 < N
    · have heq : link hab m ⁻¹' U N = Set.univ := by
        ext x; simp only [U, mem_preimage, mem_ofPred_eq, mem_univ, iff_true]
        intro n y h
        rcases (mkQ_eq_iff hab).mp h with h1 | ⟨_, h1, _⟩ | ⟨_, h1, _⟩
        · have := congrArg Prod.fst h1; omega
        · omega
        · omega
      rw [heq]; exact isOpen_univ
    · by_cases heq1 : m + 1 = N
      · have heq : link hab m ⁻¹' U N = {b}ᶜ := by
          ext x; simp only [U, mem_preimage, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
          constructor
          · intro h hxb; subst x
            have := h (m + 1) a (link_glue hab m).symm
            omega
          · intro hxb n y h
            rcases (mkQ_eq_iff hab).mp h with h1 | ⟨_, h1, _⟩ | ⟨hxb', _, _⟩
            · have := congrArg Prod.fst h1; omega
            · omega
            · exact (hxb hxb').elim
        rw [heq]; exact isClosed_singleton.isOpen_compl
      · have heq : link hab m ⁻¹' U N = ∅ := by
          ext x
          simp only [U, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_forall]
          exact ⟨m, x, rfl, by omega⟩
        rw [heq]; exact isOpen_empty
  have hcov : (Set.univ : Set (Space hab)) ⊆ ⋃ N : ℕ, U N := by
    intro q _
    obtain ⟨⟨m, x⟩, rfl⟩ := mkQ_surjective hab q
    refine mem_iUnion.mpr ⟨m + 2, fun n y h ↦ ?_⟩
    rcases (mkQ_eq_iff hab).mp h with h1 | ⟨_, h1, _⟩ | ⟨_, h1, _⟩
    · have := congrArg Prod.fst h1; omega
    · omega
    · omega
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let M := t.sup id + 1
  obtain ⟨N, hNt, hmem⟩ := mem_iUnion₂.mp (ht (mem_univ (link hab M a)))
  have hMN : M < N := hmem M a rfl
  have hNM : N ≤ t.sup id := Finset.le_sup (f := id) hNt
  omega

theorem separableSpace {X : Type} [TopologicalSpace X] [SeparableSpace X]
    {a b : X} (hab : a ≠ b) : SeparableSpace (Space hab) :=
  (mkQ_surjective hab).denseRange.separableSpace (continuous_mkQ hab)

theorem not_ccc {X : Type} [TopologicalSpace X]
    {a b : X} (hab : a ≠ b)
    (hnc : ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)) :
    ¬(∀ S : Set (Set (Space hab)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  apply hnc
  intro S hSo hSd
  let S' : Set (Set X) := {s ∈ S | a ∉ s ∧ b ∉ s}
  let Sa : Set (Set X) := {s ∈ S | a ∈ s}
  let Sb : Set (Set X) := {s ∈ S | b ∈ s}
  have hSa_sub : Sa.Subsingleton := fun s hs t ht ↦ by
    by_contra hne
    exact disjoint_left.mp (hSd hs.1 ht.1 hne) hs.2 ht.2
  have hSb_sub : Sb.Subsingleton := fun s hs t ht ↦ by
    by_contra hne
    exact disjoint_left.mp (hSd hs.1 ht.1 hne) hs.2 ht.2
  have hSsub : S ⊆ S' ∪ Sa ∪ Sb := fun s hs ↦ by
    by_cases ha : a ∈ s
    · exact Or.inl (Or.inr ⟨hs, ha⟩)
    · by_cases hb : b ∈ s
      · exact Or.inr ⟨hs, hb⟩
      · exact Or.inl (Or.inl ⟨hs, ha, hb⟩)
  let emb : Set X → Set (Space hab) := fun s ↦ link hab 0 '' s
  have hemb_inj : InjOn emb S' := fun s hs t ht heq ↦ by
    have := congrArg (fun u ↦ link hab 0 ⁻¹' u) heq
    simpa [emb, preimage_image_eq _ (link_injective hab 0)] using this
  have hcnt : (emb '' S').Countable := by
    refine hccc (emb '' S') ?_ ?_
    · rintro _ ⟨s, hs, rfl⟩
      exact ⟨isOpen_link_image hab 0 (hSo s hs.1).1 (Or.inl rfl) hs.2.2,
        (hSo s hs.1).2.image _⟩
    · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      exact link_image_disjoint_same hab (hSd hs.1 ht.1 fun h ↦ hne (congrArg emb h))
  have hS'cnt : S'.Countable := by
    have hpre : ((fun s : S' ↦ emb s.val) ⁻¹' (emb '' S')).Countable :=
      hcnt.preimage fun s t h ↦ Subtype.ext (hemb_inj s.property t.property h)
    have heq : (fun s : S' ↦ emb s.val) ⁻¹' (emb '' S') = Set.univ :=
      eq_univ_of_forall fun s ↦ ⟨s.val, s.property, rfl⟩
    rw [heq] at hpre
    exact countable_coe_iff.mp (Set.countable_univ_iff.mp hpre)
  exact ((hS'cnt.union hSa_sub.countable).union hSb_sub.countable).mono hSsub

theorem connectedSpace {X : Type} [TopologicalSpace X] [ConnectedSpace X]
    {a b : X} (hab : a ≠ b) : ConnectedSpace (Space hab) := by
  have hseg : ∀ N : ℕ, IsPreconnected (⋃ m ≤ N, range (link hab m)) := by
    intro N
    induction N with
    | zero =>
      have heq : (⋃ m ≤ 0, range (link hab m)) = range (link hab 0) := by
        ext q; simp
      rw [heq, ← image_univ]
      exact isPreconnected_univ.image _ (continuous_link hab 0).continuousOn
    | succ N ih =>
      have heq : (⋃ m ≤ N + 1, range (link hab m)) =
          (⋃ m ≤ N, range (link hab m)) ∪ range (link hab (N + 1)) := by
        ext q
        simp only [mem_iUnion, mem_union, mem_range]
        constructor
        · rintro ⟨m, hm, x, rfl⟩
          rcases Nat.le_succ_iff.mp hm with hle | rfl
          · exact Or.inl ⟨m, hle, x, rfl⟩
          · exact Or.inr ⟨x, rfl⟩
        · rintro (⟨m, hm, x, rfl⟩ | ⟨x, rfl⟩)
          · exact ⟨m, Nat.le_succ_of_le hm, x, rfl⟩
          · exact ⟨N + 1, le_rfl, x, rfl⟩
      rw [heq]
      refine ih.union (link hab N b)
        (mem_iUnion.mpr ⟨N, mem_iUnion.mpr ⟨le_rfl, b, rfl⟩⟩)
        ⟨a, (link_glue hab N).symm⟩ ?_
      rw [← image_univ]
      exact isPreconnected_univ.image _ (continuous_link hab (N + 1)).continuousOn
  have huniv : (Set.univ : Set (Space hab)) = ⋃ N : ℕ, (⋃ m ≤ N, range (link hab m)) := by
    ext q
    simp only [mem_univ, mem_iUnion, mem_range, true_iff]
    obtain ⟨⟨m, x⟩, rfl⟩ := mkQ_surjective hab q
    exact ⟨m, m, le_rfl, x, rfl⟩
  have hpre : PreconnectedSpace (Space hab) := ⟨by
    rw [huniv]
    exact isPreconnected_iUnion ⟨link hab 0 a, mem_iInter.mpr fun N ↦
      mem_iUnion.mpr ⟨0, mem_iUnion.mpr ⟨Nat.zero_le N, a, rfl⟩⟩⟩ hseg⟩
  exact { toPreconnectedSpace := hpre, toNonempty := inferInstance }

private theorem open_connected_nhd {Y : Type*} [TopologicalSpace Y] [LocallyConnectedSpace Y]
    {y : Y} {U : Set Y} (hUo : IsOpen U) (hyU : y ∈ U) :
    ∃ W : Set Y, IsOpen W ∧ y ∈ W ∧ IsConnected W ∧ W ⊆ U :=
  ⟨connectedComponentIn U y, hUo.connectedComponentIn, mem_connectedComponentIn hyU,
    ⟨⟨y, mem_connectedComponentIn hyU⟩, isPreconnected_connectedComponentIn⟩,
    connectedComponentIn_subset U y⟩

theorem locallyConnectedSpace {X : Type} [TopologicalSpace X] [T1Space X]
    [LocallyConnectedSpace X] {a b : X} (hab : a ≠ b) :
    LocallyConnectedSpace (Space hab) := by
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro q U hU
  obtain ⟨U₀, hU₀U, hU₀o, hqU₀⟩ := mem_nhds_iff.mp hU
  obtain ⟨n, x, rfl, hc⟩ := exists_canonical hab q
  by_cases hxb : x = b
  · subst x
    have hO1o : IsOpen ((link hab n ⁻¹' U₀) \ {a}) :=
      (isOpen_iff.mp hU₀o n).sdiff isClosed_singleton
    have hO2o : IsOpen ((link hab (n + 1) ⁻¹' U₀) \ {b}) :=
      (isOpen_iff.mp hU₀o (n + 1)).sdiff isClosed_singleton
    obtain ⟨V₁, hV₁o, hbV₁, hV₁c, hV₁sub⟩ := open_connected_nhd hO1o ⟨hqU₀, hab.symm⟩
    have haU₀ : a ∈ link hab (n + 1) ⁻¹' U₀ := by
      change link hab (n + 1) a ∈ U₀
      rw [← link_glue hab n]
      exact hqU₀
    obtain ⟨V₂, hV₂o, haV₂, hV₂c, hV₂sub⟩ := open_connected_nhd hO2o ⟨haU₀, hab⟩
    let W : Set (Space hab) := link hab n '' V₁ ∪ link hab (n + 1) '' V₂
    have hWo : IsOpen W := isOpen_glue_union hab n hV₁o hV₂o
      (Or.inr fun h ↦ (hV₁sub h).2 rfl) (fun h ↦ (hV₂sub h).2 rfl) hbV₁ haV₂
    have hWconn : IsPreconnected W :=
      (hV₁c.isPreconnected.image _ (continuous_link hab n).continuousOn).union
        (link hab n b) ⟨b, hbV₁, rfl⟩ ⟨a, haV₂, (link_glue hab n).symm⟩
        (hV₂c.isPreconnected.image _ (continuous_link hab (n + 1)).continuousOn)
    refine ⟨W, hWo.mem_nhds (Or.inl ⟨b, hbV₁, rfl⟩), hWconn, ?_⟩
    rintro _ (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩)
    · exact hU₀U (hV₁sub hy).1
    · exact hU₀U (hV₂sub hy).1
  · let O : Set X :=
      if n = 0 then (link hab n ⁻¹' U₀) \ {b} else (link hab n ⁻¹' U₀) \ {a, b}
    have hOo : IsOpen O := by
      dsimp only [O]; split_ifs
      · exact (isOpen_iff.mp hU₀o n).sdiff isClosed_singleton
      · exact (isOpen_iff.mp hU₀o n).sdiff (isClosed_singleton.union isClosed_singleton)
    have hxO : x ∈ O := by
      dsimp only [O]; split_ifs with h0
      · exact ⟨hqU₀, hxb⟩
      · exact ⟨hqU₀, by
          rintro (rfl | rfl)
          · exact hc.resolve_left h0 rfl
          · exact hxb rfl⟩
    obtain ⟨V, hVo, hxV, hVc, hVsub⟩ := open_connected_nhd hOo hxO
    have hVa : n = 0 ∨ a ∉ V := by
      by_cases h0 : n = 0
      · exact Or.inl h0
      · right; intro haV; have := hVsub haV; simp [O, h0] at this
    have hVb : b ∉ V := fun hbV ↦ by
      have := hVsub hbV; dsimp only [O] at this; split_ifs at this <;> simp at this
    have hWo : IsOpen (link hab n '' V) := isOpen_link_image hab n hVo hVa hVb
    refine ⟨link hab n '' V, hWo.mem_nhds ⟨x, hxV, rfl⟩,
      hVc.isPreconnected.image _ (continuous_link hab n).continuousOn, ?_⟩
    rintro _ ⟨y, hy, rfl⟩
    have := hVsub hy
    dsimp only [O] at this; split_ifs at this <;> exact hU₀U this.1

theorem sequentiallyDiscreteSpace {X : Type} [TopologicalSpace X] [T1Space X]
    [SequentiallyDiscreteSpace X] {a b : X} (hab : a ≠ b) :
    SequentiallyDiscreteSpace (Space hab) := by
  constructor
  intro u q hu
  obtain ⟨n, x, rfl, hc⟩ := exists_canonical hab q
  have hna : IsOpen ({a}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hnb : IsOpen ({b}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  by_cases hxb : x = b
  · subst x
    have hWo : IsOpen (link hab n '' ({a}ᶜ) ∪ link hab (n + 1) '' ({b}ᶜ)) :=
      isOpen_glue_union hab n hna hnb (Or.inr fun h ↦ h rfl) (fun h ↦ h rfl) hab.symm hab
    have hev : ∀ᶠ k in atTop, u k ∈ range (link hab n) ∪ range (link hab (n + 1)) :=
      (hu.eventually (hWo.mem_nhds (Or.inl ⟨b, hab.symm, rfl⟩))).mono fun k hk ↦
        (union_subset_union (image_subset_range _ _) (image_subset_range _ _)) hk
    by_contra hnot
    rw [Filter.not_eventually] at hnot
    have hfreq12 : (∃ᶠ k in atTop, u k ≠ link hab n b ∧ u k ∈ range (link hab n)) ∨
        (∃ᶠ k in atTop, u k ≠ link hab n b ∧ u k ∈ range (link hab (n + 1))) := by
      by_contra hboth
      push Not at hboth
      have hbad : ∀ᶠ k in atTop, u k = link hab n b := by
        filter_upwards [hev, hboth.1, hboth.2] with k hk h1 h2
        by_contra hne
        rcases hk with h | h
        · exact h1 hne h
        · exact h2 hne h
      obtain ⟨k, hk1, hk2⟩ := (hbad.and_frequently hnot).exists
      exact hk2 hk1
    rcases hfreq12 with h1 | h2
    · obtain ⟨φ, hφ_mono, hφ⟩ := Filter.extraction_of_frequently_atTop h1
      choose y hy using fun k ↦ (hφ k).2
      have hlim : Tendsto y atTop (𝓝 b) := by
        rw [(isClosedEmbedding_link hab n).isInducing.tendsto_nhds_iff]
        have : link hab n ∘ y = u ∘ φ := funext hy
        rw [this]
        exact hu.comp hφ_mono.tendsto_atTop
      have hevy := SequentiallyDiscreteSpace.eventually_eq_of_tendsto y b hlim
      obtain ⟨k, hk⟩ := hevy.exists
      exact (hφ k).1 (by rw [← hy k, hk])
    · obtain ⟨φ, hφ_mono, hφ⟩ := Filter.extraction_of_frequently_atTop h2
      choose y hy using fun k ↦ (hφ k).2
      have hlim : Tendsto y atTop (𝓝 a) := by
        rw [(isClosedEmbedding_link hab (n + 1)).isInducing.tendsto_nhds_iff]
        have : link hab (n + 1) ∘ y = u ∘ φ := funext hy
        rw [this, ← link_glue hab n]
        exact hu.comp hφ_mono.tendsto_atTop
      have hevy := SequentiallyDiscreteSpace.eventually_eq_of_tendsto y a hlim
      obtain ⟨k, hk⟩ := hevy.exists
      exact (hφ k).1 (by rw [← hy k, hk, ← link_glue hab n])
  · let U : Set X := if n = 0 then {b}ᶜ else {a}ᶜ ∩ {b}ᶜ
    have hUo : IsOpen U := by
      dsimp only [U]; split_ifs
      · exact hnb
      · exact hna.inter hnb
    have hUa : n = 0 ∨ a ∉ U := by
      by_cases h0 : n = 0
      · exact Or.inl h0
      · right; simp [U, h0]
    have hUb : b ∉ U := by dsimp only [U]; split_ifs <;> simp
    have hxU : x ∈ U := by
      dsimp only [U]; split_ifs with h0
      · exact hxb
      · exact ⟨hc.resolve_left h0, hxb⟩
    have hev : ∀ᶠ k in atTop, u k ∈ range (link hab n) :=
      (hu.eventually ((isOpen_link_image hab n hUo hUa hUb).mem_nhds ⟨x, hxU, rfl⟩)).mono
        fun k hk ↦ image_subset_range _ _ hk
    classical
    let y : ℕ → X := fun k ↦ if h : u k ∈ range (link hab n) then h.choose else x
    have hy : ∀ᶠ k in atTop, link hab n (y k) = u k := hev.mono fun k hk ↦ by
      simp only [y, hk, ↓reduceDIte]
      exact hk.choose_spec
    have hlim : Tendsto y atTop (𝓝 x) := by
      rw [(isClosedEmbedding_link hab n).isInducing.tendsto_nhds_iff]
      exact hu.congr' (hy.mono fun _ hk ↦ hk.symm)
    have hevy := SequentiallyDiscreteSpace.eventually_eq_of_tendsto y x hlim
    filter_upwards [hy, hevy] with k h1 h2
    rw [← h1, h2]

theorem containsBetaNat {X : Type} [TopologicalSpace X] [T1Space X]
    {a b : X} (hab : a ≠ b) (h : ContainsBetaNat X) :
    ContainsBetaNat (Space hab) := by
  obtain ⟨e, he⟩ := h
  exact ⟨link hab 0 ∘ e, (isClosedEmbedding_link hab 0).isEmbedding.comp he⟩

theorem card_eq {X : Type} [Infinite X] {a b : X} (hab : a ≠ b) :
    #(Space hab) = #X := by
  apply le_antisymm
  · refine (mk_le_of_surjective (mkQ_surjective hab)).trans ?_
    rw [mk_prod, mk_nat, lift_id, lift_id]
    exact mul_le_of_le (aleph0_le_mk X) (aleph0_le_mk X) le_rfl
  · exact mk_le_of_injective (link_injective hab 0)

end TopologyByExample.CompactChain
