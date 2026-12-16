/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle01
import all TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Spaces.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.MetricAndDimension.Bundle07
import TopologyByExample.Theorems.General.Bundle07

/-!
# A marked layered Dowker space

Add countably many stationary predicates and a family of shifting marks to
Balogh's diagonal construction. The former give a continuous projection to
Cantor space. The latter separate heights locally on the fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function Filter Topology

namespace TopologyByExample.MarkedBalogh

open Balogh

private abbrev Marks := {u : Index → ℕ // {l | u l ≠ 0}.Countable}

private abbrev Code := Catalogue × Marks × Index

private theorem marks_bound : #Marks ≤ 𝔠 := by
  let g (u : Marks) : CountableSet (Index × ℕ) :=
    ⟨(fun l ↦ (l, u.val l)) '' {l | u.val l ≠ 0}, u.property.image _⟩
  have hi : Injective g := by
    intro u v h
    ext l
    have le_of {p q : Marks} (he : g p = g q) : p.val l ≤ q.val l := by
      by_cases hl : p.val l = 0
      · simp [hl]
      have hm : (l, p.val l) ∈ (g q).val :=
        he ▸ (show (l, p.val l) ∈ (g p).val from ⟨l, hl, rfl⟩)
      obtain ⟨t, _, ht⟩ := hm
      obtain ⟨rfl, eq⟩ := Prod.mk.inj ht
      exact eq.ge
    exact le_antisymm (le_of h) (le_of h.symm)
  exact (mk_le_of_injective hi).trans (mk_countableSet_le (mk_prod_le_continuum
    mk_set_nat.le (by simp [aleph0_le_continuum])))

private theorem code_exists : ∃ e : Code ↪ Index, ∀ k, 0 ∈ e k := by
  have hI := mk_set_nat.le
  have hc : #Catalogue ≤ 𝔠 :=
    mk_prod_le_continuum (mk_countableSet_le hI)
      (mk_countableSet_le (mk_prod_le_continuum (mk_countableSet_le hI) hI))
  obtain ⟨e⟩ : Nonempty (Code ↪ Index) :=
    (mk_prod_le_continuum hc (mk_prod_le_continuum marks_bound hI)).trans mk_set_nat.ge
  let f (k : Code) : Index := insert 0 (Nat.succ '' e k)
  have h (k : Code) (n : ℕ) : n ∈ e k ↔ n+1 ∈ f k := by simp [f]
  refine ⟨⟨f, ?_⟩, fun _ ↦ mem_insert _ _⟩
  intro a b eab
  exact e.injective (Set.ext fun n ↦ (h a n).trans (eab ▸ (h b n).symm))

private def code : Code ↪ Index := code_exists.choose

private theorem fresh (u : Marks) (k : Catalogue) {X : Set Index} (hX : X.Countable) :
    ∃ t, code (k,u,t) ∉ X := by
  by_contra! h
  let f (t : Index) : X := ⟨code (k,u,t), h t⟩
  have hi : Injective f := fun _ _ he ↦
    (Prod.mk.inj (Prod.mk.inj (code.injective (congrArg Subtype.val he))).2).2
  have : Countable X := hX.to_subtype
  exact (not_le_of_gt aleph0_lt_continuum) <|
    mk_set_nat ▸ ((mk_le_of_injective hi).trans mk_le_aleph0)

open scoped Classical in
private def mark (x l : Index) : ℕ :=
  if x = l then 1 else if h : ∃ p, code p = x then h.choose.2.1.val l else 0

private theorem mark_code {p : Code} {l : Index} (h : code p ≠ l) :
    mark (code p) l = p.2.1.val l := by
  simp [mark, h]

private theorem mark_off {x l : Index} (hx : 0 ∉ x) (h : mark x l ≠ 0) : x = l := by
  have he : ¬∃ p, code p = x := by
    rintro ⟨p, rfl⟩
    exact hx (code_exists.choose_spec p)
  by_contra hn
  exact h (by simp [mark, he, hn])

private def tag (l : Index) : Set Index := {x | mark x l ≠ 0}

private def cut (p : Index × ℕ) : Set Index := {x | mark x p.1 = p.2 + 1}

private def bit (i : ℕ) : Set Index := {x | i ∉ x}

private theorem sparse_witness (l r : Index) (j : ℕ) :
    ∃ x, mark x l = j+1 ∧ (l ≠ r → mark x r = 0) := by
  classical
  let u : Marks := ⟨fun a ↦ if a = l then j+1 else 0,
    (countable_singleton l).mono fun a ha ↦ by simpa using ha⟩
  obtain ⟨k⟩ : Nonempty Catalogue := ⟨⟨∅, countable_empty⟩, ⟨∅, countable_empty⟩⟩
  obtain ⟨t, ht⟩ := fresh u k ((countable_singleton r).insert l)
  simp only [mem_insert_iff, mem_singleton_iff, not_or] at ht
  exact ⟨code (k,u,t), by simp [mark_code ht.1, u],
    fun hn ↦ by simp [mark_code ht.2, u, hn.symm]⟩

private theorem tag_inj : Injective tag := by
  intro l r e
  obtain ⟨x, hx, hn⟩ := sparse_witness l r 0
  by_contra h
  exact (show x ∈ tag r from e ▸ (show x ∈ tag l by simp [tag, hx])) (hn h)

private theorem cut_inj : Injective cut := by
  rintro ⟨l, i⟩ ⟨r, j⟩ e
  obtain ⟨x, hx, hn⟩ := sparse_witness l r i
  have h : mark x r = j+1 := (show x ∈ cut (r,j) from e ▸ (show x ∈ cut (l,i) from hx))
  have he : l = r := by_contra fun hh ↦ Nat.succ_ne_zero j (h.symm.trans (hn hh))
  subst r
  exact Prod.ext rfl (Nat.succ.inj (hx.symm.trans h))

private theorem distinct (p : Index × ℕ) (i : ℕ) : cut p ≠ bit i := by
  intro e
  have h {x : Index} (hx : 0 ∉ x) (hi : i ∉ x) : x = p.1 := by
    have hm : x ∈ cut p := e.symm ▸ (show x ∈ bit i from hi)
    exact mark_off hx (hm.symm ▸ Nat.succ_ne_zero _)
  have he := (h (x := ∅) (by simp) (by simp)).trans
    (h (x := {i+1}) (by simp) (by simp)).symm
  exact (singleton_nonempty _).ne_empty he.symm

open scoped Classical in
private def modified (S : Set Index) : Set Index :=
  if h : ∃ p, cut p = S then cut (h.choose.1, h.choose.2 + 1)
  else if S ∈ range bit then S
  else {b | ∃ p, code p = b ∧ value p.1 b S}

private theorem mod_cut (p : Index × ℕ) :
    modified (cut p) = cut (p.1, p.2+1) := by
  have h : ∃ q, cut q = cut p := ⟨p, rfl⟩
  rw [modified, dite_eq_left h, cut_inj h.choose_spec]

private theorem mod_bit (i : ℕ) : modified (bit i) = bit i := by
  have h : ¬∃ p, cut p = bit i := fun ⟨p,h⟩ ↦ distinct p i h
  rw [modified, dite_eq_right h, ite_eq_left (mem_range_self i)]

private theorem mod_rest (p : Code) {S : Set Index} (h : S ∉ range cut) (h' : S ∉ range bit) :
    code p ∈ modified S ↔ value p.1 (code p) S := by
  rw [modified, dite_eq_right (show ¬∃ t, cut t = S from h), ite_eq_right h']
  constructor
  · rintro ⟨q, hq, hv⟩
    exact code.injective hq ▸ hv
  exact fun hv ↦ ⟨p, rfl, hv⟩

private theorem colours (f : Index → ℕ) (g : Index → Finset (Set Index)) :
    ∃ F : Index → ℕ, ∀ a b, F a = F b → f a = f b ∧
      ∀ i, bit i ∈ g a → (b ∈ bit i ↔ a ∈ bit i) := by
  classical
  have hi : Injective bit := by
    intro i j h
    by_contra hn
    have hm : ({i} : Index) ∈ bit j := fun h ↦ hn (Eq.symm h)
    exact (show ({i} : Index) ∈ bit i from h.symm ▸ hm) (mem_singleton i)
  let G (a : Index) := bit ⁻¹' (g a : Set (Set Index))
  have hG (a) : (G a).Finite := (g a).finite_toSet.preimage hi.injOn
  let S (a : Index) := (hG a).toFinset
  let T (a : Index) := (S a).filter fun i ↦ a ∈ bit i
  let e := Countable.exists_injective_nat (ℕ × Finset ℕ × Finset ℕ)
  obtain ⟨e, he⟩ := e
  refine ⟨fun a ↦ e (f a, S a, T a), fun a b h ↦ ?_⟩
  obtain ⟨hf, hs⟩ := Prod.mk.inj (he h)
  obtain ⟨hs, ht⟩ := Prod.mk.inj hs
  refine ⟨hf, fun i hi ↦ ?_⟩
  have hsa : i ∈ S a := by simpa [S, G] using hi
  have hsb : i ∈ S b := hs ▸ hsa
  have hmt : i ∈ T a ↔ i ∈ T b := by rw [ht]
  simpa [T, hsa, hsb] using hmt.symm

private theorem enlarge (g : Index → Finset (Set Index)) :
    ∃ G : Index → Finset (Set Index), (∀ a, g a ⊆ G a) ∧
      ∀ a p, cut p ∈ g a → tag p.1 ∈ G a := by
  let L (a) := ((g a).finite_toSet.preimage cut_inj.injOn).toFinset
  refine ⟨fun a ↦ g a ∪ (L a).image (fun p ↦ tag p.1),
    fun a ↦ Finset.subset_union_left, fun a p hp ↦ ?_⟩
  exact Finset.mem_union_right _ (Finset.mem_image_of_mem _ (show p ∈ L a by simpa [L] using hp))

private theorem marks (G : Index → Finset (Set Index)) {M : Set (Set Index)} {A : Set Index}
    (ha : A.Countable)
    (hd : ∀ ⦃a⦄, a ∈ A → ∀ ⦃a'⦄, a' ∈ A → a ≠ a' →
      Disjoint ((G a : Set (Set Index)) \ M) ((G a' : Set (Set Index)) \ M)) :
    ∃ u : Marks, (∀ l, tag l ∈ M → u.val l = 0) ∧
      ∀ a ∈ A, ∀ l, tag l ∈ G a → tag l ∉ M → u.val l = mark a l + 1 := by
  classical
  let P (l : Index) (a : Index) := a ∈ A ∧ tag l ∈ G a ∧ tag l ∉ M
  let u (l : Index) := if h : ∃ a, P l a then mark h.choose l + 1 else 0
  have hc : {l | u l ≠ 0}.Countable := by
    apply ((ha.biUnion fun a _ ↦ (G a).countable_toSet).preimage tag_inj).mono
    intro l hl
    by_cases h : ∃ a, P l a
    · exact mem_iUnion₂.mpr ⟨_, h.choose_spec.1, h.choose_spec.2.1⟩
    exact False.elim (hl (dite_eq_right h))
  refine ⟨⟨u, hc⟩, fun l hl ↦ dite_eq_right (fun h ↦ h.choose_spec.2.2 hl), ?_⟩
  intro a hA l hg hm
  have h : ∃ t, P l t := ⟨a, hA, hg, hm⟩
  have he : h.choose = a := by_contra fun hn ↦
    disjoint_left.mp (hd h.choose_spec.1 hA hn) h.choose_spec.2 ⟨hg,hm⟩
  change u l = _
  rw [show u l = _ from dite_eq_left h, he]

private theorem matching (f : Index → ℕ) (g : Index → Finset (Set Index))
    (h : Index → Finset Index) :
    ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧ ∀ c ∈ g a, (b ∈ modified c ↔ a ∈ c) := by
  obtain ⟨F, hf⟩ := colours f g
  obtain ⟨G, hg, ht⟩ := enlarge g
  obtain ⟨X, M, A, hX, hM, hA, haX, hhX, hd, hc⟩ := exists_rawCatalogue F G h
  obtain ⟨u, hu, hm⟩ := marks G hA hd
  let Bad := {b | ∃ l, tag l ∈ M ∧ b ∈ tag l}
  let Good := {a ∈ A | ∀ l, tag l ∈ G a → tag l ∈ M → a ∉ tag l}
  have hcov : ∀ b ∉ X ∪ Bad, ∃ a ∈ Good, F a = F b ∧
      ∀ c ∈ G a, c ∈ M → (b ∈ c ↔ a ∈ c) := by
    intro b hb
    obtain ⟨a, ha, hfa, he⟩ := hc b (fun hx ↦ hb (Or.inl hx))
    exact ⟨a, ⟨ha, fun l hl hl' hm ↦ hb (Or.inr ⟨l, hl', (he _ hl hl').mpr hm⟩)⟩, hfa, he⟩
  obtain ⟨k, hk⟩ := local_catalogue hM (hA.mono (show Good ⊆ A from sep_subset _ _))
    (fun _ ha _ ha' ↦ hd ha.1 ha'.1) hcov
  let L := tag ⁻¹' (M ∪ ⋃ a ∈ A, (G a : Set (Set Index)))
  have hL : L.Countable := (hM.union (hA.biUnion fun a _ ↦ (G a).countable_toSet)).preimage tag_inj
  obtain ⟨t, hx⟩ := fresh u k (hX.union hL)
  let p : Code := (k,u,t)
  have hbX : code p ∉ X := fun h ↦ hx (Or.inl h)
  have hbL (l) (hl : l ∈ L) : code p ≠ l := fun e ↦ hx (Or.inr (e.symm ▸ hl))
  have hb : code p ∉ Bad := by
    rintro ⟨l, hl, hn⟩
    exact hn ((mark_code (hbL l (Or.inl hl))).trans (hu _ hl))
  obtain ⟨a, ha, hfa, hv⟩ := hk (code p) (by simp [hbX, hb])
  obtain ⟨hfa, he⟩ := hf a _ hfa
  refine ⟨a, code p, fun e ↦ hbX (e ▸ haX ha.1), hfa, fun h ↦ hbX (hhX _ ha.1 h), ?_⟩
  intro c hc
  by_cases hcut : c ∈ range cut
  · obtain ⟨⟨l,j⟩, rfl⟩ := hcut
    have hl : tag l ∈ G a := ht _ _ hc
    have hne := hbL l (Or.inr (mem_iUnion₂.mpr ⟨a, ha.1, hl⟩))
    rw [mod_cut]
    change mark (code p) l = j + 1 + 1 ↔ mark a l = j+1
    rw [mark_code hne]
    change u.val l = _ ↔ _
    by_cases h : tag l ∈ M
    · have h₀ : mark a l = 0 := not_ne_iff.mp (ha.2 _ hl h)
      simp [hu l h, h₀]
    simp [hm a ha.1 l hl h]
  by_cases hbit : c ∈ range bit
  · obtain ⟨i, rfl⟩ := hbit
    rw [mod_bit]
    exact he i hc
  exact (mod_rest p hcut hbit).trans (hv _ (hg a hc))

private theorem mark_countable (a : Index) : {l | mark a l ≠ 0}.Countable := by
  classical
  by_cases h : ∃ p, code p = a
  · apply (h.choose.2.1.property.insert a).mono
    intro l hl
    by_cases he : a = l
    · exact Or.inl he.symm
    · exact Or.inr (show h.choose.2.1.val l ≠ 0 by simpa [mark, he, h] using hl)
  · apply (countable_singleton a).mono
    intro l hl
    by_contra hn
    exact hl (by simp [mark, show a ≠ l from Ne.symm hn, h])

/-- A diagonal transformation preserving coordinates and incrementing all positive marks. -/
structure Data where
  /-- Transformation between consecutive levels. -/
  d : Set Index → Set Index
  /-- Mark at a given label. -/
  m : Index → Index → ℕ
  /-- Each index carries at most countably many marks. -/
  support : ∀ a, {l | m a l ≠ 0}.Countable
  /-- Every index has its own mark. -/
  own : ∀ a, m a a = 1
  /-- Coordinate predicates remain fixed. -/
  stable : ∀ i : ℕ, d {a | i ∉ a} = {a | i ∉ a}
  /-- Positive mark predicates shift by one. -/
  shift : ∀ l j, d {a | m a l = j + 1} = {a | m a l = j + 1 + 1}
  /-- Balogh's diagonal condition. -/
  pairs : ∀ (f : Index → ℕ) (g : Index → Finset (Set Index)) (h : Index → Finset Index),
    ∃ a b, a ≠ b ∧ f a = f b ∧ b ∉ h a ∧ ∀ c ∈ g a, (b ∈ d c ↔ a ∈ c)

/-- A marked transformation exists in ZFC. -/
theorem exists_data : Nonempty Data :=
  ⟨modified, mark, mark_countable, fun _ ↦ by simp [mark], mod_bit,
    fun l j ↦ mod_cut (l, j), matching⟩

/-- Fix one marked transformation. -/
def system : Data := Classical.choice exists_data

/-- The layered topology for this transformation. -/
abbrev Space := Layers system.d

/-- The obstruction from the initial unions of levels still applies. -/
theorem not_countablyMetacompact : ¬ CountablyMetacompactSpace Space :=
  not_countablyMetacompactSpace_of_diagonal _ system.pairs

open scoped Classical in
private def proj (x : Space) (i : ℕ) : Bool := decide (i ∉ x.index)

private theorem proj_cont : Continuous proj := by
  classical
  apply continuous_pi
  intro i
  apply continuous_def.mpr
  intro U _
  apply (Balogh.isOpen_iff _ _).mpr
  intro a n ha
  filter_upwards [eventually_cut system.d a {a | i ∉ a}] with b hb
  rw [system.stable] at hb
  change i ∉ b ↔ i ∉ a at hb
  simpa only [mem_preimage, proj, hb] using ha

private theorem index_eq {x y : Space} (h : proj x = proj y) : x.index = y.index := by
  ext i
  simpa [proj] using congrFun h i

/-- A continuous countable-to-one map into Cantor space. -/
theorem projection : ∃ f : Space → ℕ → Bool, Continuous f ∧ ∀ t, (f ⁻¹' {t}).Countable := by
  refine ⟨proj, proj_cont, fun t ↦ ?_⟩
  apply Set.countable_of_injective_of_countable_image (f := Layers.height)
  · rintro ⟨a,n⟩ hx ⟨b,m⟩ hy he
    have hab := index_eq ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)
    exact congrArg₂ Layers.mk hab he
  exact to_countable _

private def patch (l : Index) (v : ℕ) : Set Space :=
  {x | 0 < system.m x.index l ∧ system.m x.index l + x.height = v}

private theorem op (l v) : IsOpen (patch l v) := by
  apply (Balogh.isOpen_iff _ _).mpr
  intro a n ha
  change 0 < system.m a l ∧ system.m a l + (n+1) = v at ha
  obtain ⟨j, hj⟩ := Nat.exists_eq_succ_of_ne_zero ha.1.ne'
  filter_upwards [eventually_cut system.d a {a | system.m a l = j + 1}] with b hb
  rw [system.shift] at hb
  have he : system.m b l = j+1+1 := hb.mpr hj
  change 0 < system.m b l ∧ system.m b l + n = v
  omega

/-- An open union of squares separates the different heights in each fibre. -/
theorem gdelta : IsGδ (diagonal Space) := by
  let W := ⋃ l, ⋃ v, patch l v ×ˢ patch l v
  have hw : IsOpen W := isOpen_iUnion fun l ↦ isOpen_iUnion fun v ↦ (op l v).prod (op l v)
  let F (x : Space × Space) := (proj x.1, proj x.2)
  have hf : Continuous F := (proj_cont.comp continuous_fst).prodMk (proj_cont.comp continuous_snd)
  have he : diagonal Space = W ∩ F ⁻¹' diagonal (ℕ → Bool) := by
    ext ⟨x,y⟩
    constructor
    · rintro (h : x = y)
      subst y
      have h : x ∈ patch x.index (1 + x.height) := by simp [patch, system.own]
      exact ⟨mem_iUnion₂.mpr ⟨x.index, _, h, h⟩, rfl⟩
    rintro ⟨hw, h⟩
    have hi : x.index = y.index := index_eq h
    obtain ⟨l, v, hx, hy⟩ := mem_iUnion₂.mp hw
    have hh := hx.2.trans hy.2.symm
    rw [hi] at hh
    exact congrArg₂ Layers.mk hi (Nat.add_left_cancel hh)
  rw [he]
  exact hw.isGδ.inter (isClosed_diagonal.isGδ.preimage hf)

/-- The countable fibres over Cantor space give hereditary realcompactness. -/
theorem hereditaryRealcompact : HereditarilyRealcompactSpace Space := by
  obtain ⟨f, hc, hf⟩ := projection
  have : RealcompactSpace (ℕ → Bool) := realcompactSpace_of_lindelofSpace
  exact hereditaryRealcompact_of_countable_fibres hc hf

/-- Shrinking the neighbourhood of each centre to its own patch makes a
point-countable refinement. -/
theorem metaLindelof : MetaLindelofSpace Space := by
  constructor
  intro U hu hc
  choose W hw hx using fun x : Space ↦ mem_sUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃₀ U)
  let V (a : Index) (n : ℕ) := W ⟨a, n⟩ ∩ patch a (1 + n)
  let R := ⋃ a, range (V a)
  refine ⟨fun _ ↦ R, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · intro v hv
    obtain ⟨a, n, rfl⟩ := mem_iUnion.mp hv
    exact (hu _ (hw _)).inter (op _ _)
  · apply eq_univ_of_forall
    rintro ⟨a, n⟩
    refine mem_sUnion.mpr ⟨V a n, mem_iUnion.mpr ⟨a, n, rfl⟩, hx _, ?_⟩
    change 0 < system.m a a ∧ system.m a a + n = 1 + n
    simp [system.own]
  · intro v hv
    obtain ⟨a, n, rfl⟩ := mem_iUnion.mp hv
    exact ⟨_, hw _, inter_subset_left⟩
  · intro x
    apply ((system.support x.index).biUnion fun a _ ↦ countable_range (V a)).mono
    rintro v ⟨hv, h⟩
    obtain ⟨a, n, rfl⟩ := mem_iUnion.mp hv
    exact mem_iUnion₂.mpr ⟨a, h.2.1.ne', n, rfl⟩

end TopologyByExample.MarkedBalogh
