/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsSplit

/-!
# Products of strongly two-homogeneous Noetherian spaces

Minimal infinite closed subsets recognise the relation of sharing a
coordinate. In a product of two connected T₁ strongly two-homogeneous
Noetherian spaces, the homeomorphisms must act coordinatewise up to
interchanging the two coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ClosedLines

variable {X Y Z W : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [TopologicalSpace W]

private structure Line (S : Set X) : Prop where
  closed : IsClosed S
  infinite : S.Infinite
  cofinite : ∀ U : Set X, IsOpen U → ∀ x ∈ S, x ∈ U → (S \ U).Finite

private theorem Line.image {S : Set X} (h : Line S) {f : X → Y}
    (hf : Continuous f) (hi : Function.Injective f) (hc : IsClosed (f '' S)) :
    Line (f '' S) := by
  refine ⟨hc, h.infinite.image hi.injOn, ?_⟩
  rintro U hu _ ⟨x, hx, rfl⟩ hxu
  refine ((h.cofinite _ (hu.preimage hf) x hx hxu).image f).subset ?_
  rintro _ ⟨⟨y, hy, rfl⟩, hn⟩
  exact ⟨y, ⟨hy, hn⟩, rfl⟩

private theorem Line.map {S : Set X} (h : Line S) (e : X ≃ₜ Y) : Line (e '' S) :=
  h.image e.continuous e.injective (e.isClosedMap _ h.closed)

private theorem exists_line [Infinite X] [NoetherianSpace X] :
    ∃ S : Set X, Line S := by
  obtain ⟨S, hs, hm⟩ := wellFounded_lt.has_min
    {T : Closeds X | (T : Set X).Infinite} ⟨⊤, infinite_univ⟩
  refine ⟨S, S.isClosed, hs, ?_⟩
  intro U hu x hx hxu
  by_contra hi
  refine hm ⟨(S : Set X) \ U, S.isClosed.sdiff hu⟩ hi ?_
  exact lt_of_le_not_ge sdiff_subset (fun h ↦ (h hx).2 hxu)

private theorem line_through [Infinite X] [NoetherianSpace X]
    [StronglyTwoHomogeneousSpace X] {x y : X} (hne : x ≠ y) :
    ∃ S : Set X, Line S ∧ x ∈ S ∧ y ∈ S := by
  obtain ⟨S, hs⟩ := exists_line (X := X)
  obtain ⟨a, ha, b, hb, hab⟩ := hs.infinite.nontrivial
  obtain ⟨e, he, hf⟩ := StronglyTwoHomogeneousSpace.out a b x y hab hne
  exact ⟨e '' S, hs.map e, ⟨a, ha, he⟩, ⟨b, hb, hf⟩⟩

private theorem Line.mix {S : Set (X × Y)} (h : Line S) {p q : X × Y}
    (hp : p ∈ S) (hq : q ∈ S) : (p.1, q.2) ∈ S := by
  rw [← h.closed.closure_eq]
  apply mem_closure_iff.mpr
  intro U hu hx
  obtain ⟨A, B, ha, hb, hpa, hqb, hsub⟩ := isOpen_prod_iff.mp hu _ _ hx
  obtain ⟨z, hz, hn⟩ := h.infinite.exists_notMem_finite
    ((h.cofinite _ (ha.preimage continuous_fst) p hp hpa).union
      (h.cofinite _ (hb.preimage continuous_snd) q hq hqb))
  refine ⟨z, hsub ⟨?_, ?_⟩, hz⟩
  · exact Classical.byContradiction fun h ↦ hn (.inl ⟨hz, h⟩)
  · exact Classical.byContradiction fun h ↦ hn (.inr ⟨hz, h⟩)

private def Adj (p q : X × Y) := p.1 = q.1 ∨ p.2 = q.2

private theorem Line.adj [T1Space X] [T1Space Y] {S : Set (X × Y)}
    (h : Line S) {p q : X × Y} (hp : p ∈ S) (hq : q ∈ S) : Adj p q := by
  by_contra hn
  have h₁ : q.1 ≠ p.1 := fun e ↦ hn (.inl e.symm)
  have h₂ : q.2 ≠ p.2 := fun e ↦ hn (.inr e.symm)
  have hc := h.cofinite _ (isOpen_compl_singleton.preimage continuous_fst) q hq h₁
  have hd := h.cofinite _ (isOpen_compl_singleton.preimage continuous_snd) q hq h₂
  apply h.infinite
  refine ((hd.image Prod.fst).prod (hc.image Prod.snd)).subset ?_
  intro z hz
  exact ⟨⟨_, ⟨h.mix hz hp, fun u ↦ u rfl⟩, rfl⟩, ⟨_, ⟨h.mix hp hz, fun u ↦ u rfl⟩, rfl⟩⟩

private theorem horizontal [Infinite X] [NoetherianSpace X] [StronglyTwoHomogeneousSpace X]
    [T1Space Y] {a b : X} (hne : a ≠ b) (y : Y) :
    ∃ S : Set (X × Y), Line S ∧ (a, y) ∈ S ∧ (b, y) ∈ S := by
  obtain ⟨S, h, ha, hb⟩ := line_through hne
  let i : X → X × Y := fun x ↦ (x, y)
  have hc : IsClosed (i '' S) := by
    have he : i '' S = S ×ˢ {y} := by
      ext ⟨x, z⟩
      simp [i]
      tauto
    rw [he]
    exact h.closed.prod isClosed_singleton
  exact ⟨_, h.image (continuous_id.prodMk continuous_const)
    (fun _ _ e ↦ congrArg Prod.fst e) hc, mem_image_of_mem _ ha, mem_image_of_mem _ hb⟩

section Factors

variable [T1Space X] [PreconnectedSpace X] [NoetherianSpace X] [StronglyTwoHomogeneousSpace X]
  [T1Space Y] [PreconnectedSpace Y] [NoetherianSpace Y] [StronglyTwoHomogeneousSpace Y]

private theorem adj_map (e : X × Y ≃ₜ X × Y) {p q : X × Y} (h : Adj p q) :
    Adj (e p) (e q) := by
  obtain ⟨x, y⟩ := p
  obtain ⟨u, v⟩ := q
  change x = u ∨ y = v at h
  rcases h with rfl | rfl
  · by_cases hy : y = v
    · rw [hy]; exact .inl rfl
    let : Nontrivial Y := ⟨y, v, hy⟩
    let : Infinite Y := PreconnectedSpace.infinite
    obtain ⟨S, hs, hp, hq⟩ := horizontal hy x
    let f := (Homeomorph.prodComm Y X).trans e
    exact (hs.map f).adj (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)
  · by_cases hx : x = u
    · rw [hx]; exact .inl rfl
    let : Nontrivial X := ⟨x, u, hx⟩
    let : Infinite X := PreconnectedSpace.infinite
    obtain ⟨S, hs, hp, hq⟩ := horizontal hx y
    exact (hs.map e).adj (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

end Factors


omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem common {p q r : X × Y} (hpq : p ≠ q) (he : p.2 = q.2)
    (hp : Adj r p) (hq : Adj r q) : r.2 = p.2 := by
  rcases hp with hp | hp
  · rcases hq with hq | hq
    · exact (hpq (Prod.ext (hp.symm.trans hq) he)).elim
    · exact hq.trans he.symm
  · exact hp

private theorem preserve (e : X × Y ≃ₜ Z × W)
    (hadj : ∀ p q, Adj p q ↔ Adj (e p) (e q)) {p q : X × Y}
    (hpq : p ≠ q) (hu : p.2 = q.2) (hv : (e p).2 = (e q).2) :
    (∀ r s, r.1 = s.1 → (e r).1 = (e s).1) ∧
      (∀ r s, r.2 = s.2 → (e r).2 = (e s).2) := by
  have hr (r : X × Y) : r.2 = p.2 ↔ (e r).2 = (e p).2 := by
    constructor
    · intro h
      exact common (e.injective.ne hpq) hv ((hadj _ _).mp (.inr h))
        ((hadj _ _).mp (.inr (h.trans hu)))
    · intro h
      exact common hpq hu ((hadj _ _).mpr (.inr h)) ((hadj _ _).mpr (.inr (h.trans hv)))
  have hf (r : X × Y) : (e r).1 = (e (r.1, p.2)).1 := by
    by_cases h : r.2 = p.2
    · rw [← h]
    exact ((hadj r (r.1, p.2)).mp (.inl rfl)).resolve_right
      (fun k ↦ h ((hr r).mpr (k.trans ((hr _).mp rfl))))
  refine ⟨fun r s h ↦ (hf r).trans (by rw [h]; exact (hf s).symm), ?_⟩
  intro r s h
  rcases (hadj r s).mp (.inr h) with k | k
  · have ht := e.injective (Prod.ext ((hf r).symm.trans (k.trans (hf s)))
      (((hr (r.1, p.2)).mp rfl).trans ((hr (s.1, p.2)).mp rfl).symm))
    have he : r.1 = s.1 := (Prod.mk.inj ht).1
    exact congrArg (fun t ↦ (e t).2) (Prod.ext he h)
  exact k

private theorem factor (e : X × Y ≃ₜ Z × W)
    (hadj : ∀ p q, Adj p q ↔ Adj (e p) (e q)) {p q : X × Y}
    (hpq : p ≠ q) (hu : p.2 = q.2) (hv : (e p).2 = (e q).2) :
    ∃ (f : X ≃ₜ Z) (g : Y ≃ₜ W), e = f.prodCongr g := by
  obtain ⟨hf, hg⟩ := preserve e hadj hpq hu hv
  have hrev (r s : Z × W) : Adj r s ↔ Adj (e.symm r) (e.symm s) := by
    simpa using (hadj (e.symm r) (e.symm s)).symm
  obtain ⟨hf', hg'⟩ := preserve e.symm hrev (e.injective.ne hpq) hv (by simpa using hu)
  let f : X ≃ₜ Z :=
    { toFun := fun x ↦ (e (x, p.2)).1
      invFun := fun z ↦ (e.symm (z, (e p).2)).1
      left_inv := fun x ↦ (hf' ((e (x, p.2)).1, (e p).2) (e (x, p.2)) rfl).trans
        (congrArg Prod.fst (e.symm_apply_apply _))
      right_inv := fun z ↦
        (hf ((e.symm (z, (e p).2)).1, p.2) (e.symm (z, (e p).2)) rfl).trans
          (congrArg Prod.fst (e.apply_symm_apply _))
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  let g : Y ≃ₜ W :=
    { toFun := fun y ↦ (e (p.1, y)).2
      invFun := fun w ↦ (e.symm ((e p).1, w)).2
      left_inv := fun y ↦ (hg' ((e p).1, (e (p.1, y)).2) (e (p.1, y)) rfl).trans
        (congrArg Prod.snd (e.symm_apply_apply _))
      right_inv := fun w ↦
        (hg (p.1, (e.symm ((e p).1, w)).2) (e.symm ((e p).1, w)) rfl).trans
          (congrArg Prod.snd (e.apply_symm_apply _))
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  exact ⟨f, g, Homeomorph.ext fun r ↦
    Prod.ext (hf r (r.1, p.2) rfl) (hg r (p.1, r.2) rfl)⟩

private theorem countable_maps [CountableHomeomorphismGroup X] : Countable (X ≃ₜ Y) := by
  have := CountableHomeomorphismGroup.out (X := X)
  rcases isEmpty_or_nonempty (X ≃ₜ Y) with h | h
  · infer_instance
  obtain ⟨e⟩ := h
  apply Function.Injective.countable (f := fun f : X ≃ₜ Y ↦ f.trans e.symm)
  intro f g h
  exact Homeomorph.ext fun x ↦ e.symm.injective
    (congrArg (fun h : X ≃ₜ X ↦ h x) h)

section Factors

variable [T1Space X] [PreconnectedSpace X] [NoetherianSpace X] [StronglyTwoHomogeneousSpace X]
  [T1Space Y] [PreconnectedSpace Y] [NoetherianSpace Y] [StronglyTwoHomogeneousSpace Y]

/-- Strong two-homogeneity of this product forces one factor to be trivial. -/
theorem two (h : StronglyTwoHomogeneousSpace (X × Y)) : Subsingleton X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial X with hx | hx
  · exact .inl hx
  rcases subsingleton_or_nontrivial Y with hy | hy
  · exact .inr hy
  obtain ⟨x, z, hxz⟩ := exists_pair_ne X
  obtain ⟨y, w, hyw⟩ := exists_pair_ne Y
  obtain ⟨e, he, he'⟩ := h.out (x, y) (x, w) (x, y) (z, w)
    (fun f ↦ hyw (congrArg Prod.snd f)) (fun f ↦ hxz (congrArg Prod.fst f))
  have ht := adj_map e (p := (x, y)) (q := (x, w)) (.inl rfl)
  rw [he, he'] at ht
  exact (ht.elim hxz hyw).elim

/-- A product of two connected T₁ strongly two-homogeneous Noetherian
spaces with countable homeomorphism groups has countable homeomorphism group. -/
theorem countable [Nonempty X] [Nonempty Y]
    [CountableHomeomorphismGroup X] [CountableHomeomorphismGroup Y] :
    CountableHomeomorphismGroup (X × Y) := by
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b⟩ := ‹Nonempty Y›
  rcases subsingleton_or_nontrivial X with ht | ht
  · let : Unique X := ⟨⟨a⟩, fun x ↦ ht.elim _ _⟩
    exact (Homeomorph.countableHomeomorphismGroup_iff (Homeomorph.uniqueProd X Y)).mpr
      inferInstance
  have := CountableHomeomorphismGroup.out (X := X)
  have := CountableHomeomorphismGroup.out (X := Y)
  have : Countable (X ≃ₜ Y) := countable_maps
  have : Countable (Y ≃ₜ X) := countable_maps
  let straight (s : (X ≃ₜ X) × (Y ≃ₜ Y)) := s.1.prodCongr s.2
  let turn (s : (X ≃ₜ Y) × (Y ≃ₜ X)) := (s.1.prodCongr s.2).trans (Homeomorph.prodComm _ _)
  refine ⟨countable_univ_iff.mp (((countable_range straight).union
    (countable_range turn)).mono ?_)⟩
  intro e _
  obtain ⟨x, z, hxz⟩ := exists_pair_ne X
  have hn : (x, b) ≠ (z, b) := fun h ↦ hxz (congrArg Prod.fst h)
  have he (p q : X × Y) : Adj p q ↔ Adj (e p) (e q) :=
    ⟨adj_map e, fun k ↦ by simpa using adj_map e.symm k⟩
  rcases (he (x, b) (z, b)).mp (.inr rfl) with h | h
  · let k := e.trans (Homeomorph.prodComm X Y)
    have hk (p q : X × Y) : Adj p q ↔ Adj (k p) (k q) :=
      (he p q).trans or_comm
    obtain ⟨f, g, hk⟩ := factor k hk hn rfl h
    right
    refine ⟨(f, g), ?_⟩
    change (f.prodCongr g).trans _ = e
    rw [← hk]
    exact Homeomorph.ext fun _ ↦ rfl
  · obtain ⟨f, g, he⟩ := factor e he hn rfl h
    exact .inl ⟨(f, g), he.symm⟩

/-- With separable factors the same invariant precludes countable dense
homogeneity unless a factor is trivial. -/
theorem cdh [SeparableSpace X] [SeparableSpace Y] (h : CountableDenseHomogeneousSpace (X × Y)) :
    Subsingleton X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial X with hx | hx
  · exact .inl hx
  rcases subsingleton_or_nontrivial Y with hy | hy
  · exact .inr hy
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : ConnectedSpace Y := ⟨inferInstance⟩
  let a := Classical.arbitrary X
  let b := Classical.arbitrary Y
  obtain ⟨A, ha, da⟩ := exists_countable_dense X
  obtain ⟨B, hb, db⟩ := exists_countable_dense Y
  let D := (A \ {a}) ×ˢ (B \ {b})
  have hc : D.Countable := (ha.mono sdiff_subset).prod (hb.mono sdiff_subset)
  have hd : Dense D := (da.sdiff_singleton a).prod (db.sdiff_singleton b)
  obtain ⟨e, he⟩ := h.out D (insert (a, b) D) hc hd (hc.insert _) (hd.mono (subset_insert _ _))
  obtain ⟨p, hp, hep⟩ := (show (a, b) ∈ e '' D by rw [he]; exact mem_insert _ _)
  obtain ⟨y, hn, hy⟩ := (db.sdiff_singleton b).inter_open_nonempty _
    isOpen_compl_singleton (Set.nonempty_compl_of_nontrivial p.2)
  let q := (p.1, y)
  have hq : q ∈ D := ⟨hp.1, hy⟩
  have hm : e q ∈ insert (a, b) D := he ▸ mem_image_of_mem _ hq
  have hd' : e q ∈ D := hm.resolve_left fun h ↦
    hn (congrArg Prod.snd (e.injective (h.trans hep.symm)))
  have ht := adj_map e (p := q) (q := p) (.inl rfl)
  rw [hep] at ht
  exact (ht.elim hd'.1.2 hd'.2.2).elim

end Factors

end TopologyByExample.HomeoGroups.ClosedLines
