/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0088.Lifting
import all TopologyByExample.OpenProblems.Solutions.TbeOp0088.Fiber

/-!
# Downward reachability over a hereditarily indecomposable space

A cut in a compact set of vertically ordered fibers is a relatively clopen subset
which is downward closed on each fiber. The intersection of all cuts containing a
point is its reachable set. Its projection is a continuum. In the absence of
nontrivial cuts, reachability restricted to the inverse image of a subcontinuum
still projects onto the entire subcontinuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.TierS.Op0088

namespace Vertical

variable {A X : Type} [TopologicalSpace A] [TopologicalSpace X]
  {f : A → X} {h : A → ℝ} {S T C D : Set A} {a b : A}

/-- A relatively clopen, fiberwise downward closed subset. -/
structure Cut (f : A → X) (h : A → ℝ) (S C : Set A) : Prop where
  sub : C ⊆ S
  c : IsClosed C
  d : IsClosed (S \ C)
  down : ∀ ⦃a b⦄, a ∈ C → b ∈ S → f a = f b → h b ≤ h a → b ∈ C

/-- A compact region admitting no nontrivial cut. -/
structure Strong (f : A → X) (h : A → ℝ) (S : Set A) : Prop where
  c : IsClosed S
  all : ∀ ⦃C⦄, Cut f h S C → C.Nonempty → S ⊆ C

omit [TopologicalSpace X] in
private theorem Cut.restrict (u : Cut f h S C) (ht : IsClosed T) (hs : T ⊆ S) :
    Cut f h T (T ∩ C) := by
  refine ⟨inter_subset_left, ht.inter u.c, ?_, ?_⟩
  · rw [show T \ (T ∩ C) = T ∩ (S \ C) from Set.ext (fun x ↦ by
      simp only [mem_sdiff, mem_inter_iff]; specialize @hs x; tauto)]
    exact ht.inter u.d
  · exact fun _ _ hx hy he hl ↦ ⟨hy, u.down hx.2 (hs hy) he hl⟩

omit [TopologicalSpace X] in
private theorem Cut.trans (u : Cut f h S C) (v : Cut f h C D) : Cut f h S D := by
  refine ⟨v.sub.trans u.sub, v.c, ?_, ?_⟩
  · rw [show S \ D = (S \ C) ∪ (C \ D) from Set.ext (fun x ↦ by
      have h1 := @u.sub x
      have h2 := @v.sub x
      simp only [mem_sdiff, mem_union]; tauto)]
    exact u.d.union v.d
  · exact fun _ _ hx hy he hl ↦ v.down hx (u.down (v.sub hx) hy he hl) he hl

omit [TopologicalSpace X] in
private theorem Cut.inter (u : Cut f h S C) (v : Cut f h S D) : Cut f h S (C ∩ D) :=
  u.trans (v.restrict u.c u.sub)

omit [TopologicalSpace X] in
private theorem cut_self (f : A → X) (h : A → ℝ) (cs : IsClosed S) : Cut f h S S :=
  ⟨Subset.rfl, cs, by simp, fun _ _ _ hb _ _ ↦ hb⟩

/-- The set reachable from a point by staying on the same side of every cut
containing it. -/
def reach (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : Set A :=
  ⋂ C : {C : Set A // Cut f h S C ∧ a ∈ C}, C.val

section Basic
omit [TopologicalSpace X]

private theorem self_mem (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : a ∈ reach f h S a :=
  mem_iInter.mpr fun i ↦ i.property.2

private theorem reach_le (u : Cut f h S C) (ha : a ∈ C) : reach f h S a ⊆ C :=
  fun _ hb ↦ mem_iInter.mp hb ⟨C, u, ha⟩

private theorem closed_reach : IsClosed (reach f h S a) :=
  isClosed_iInter fun i ↦ i.property.1.c

private theorem reach_sub (cs : IsClosed S) (ha : a ∈ S) : reach f h S a ⊆ S :=
  reach_le (cut_self _ _ cs) ha

private theorem reach_down (ha : b ∈ reach f h S a) {c : A} (hc : c ∈ S)
    (he : f b = f c) (hl : h c ≤ h b) : c ∈ reach f h S a :=
  mem_iInter.mpr fun i ↦ i.property.1.down (mem_iInter.mp ha i) hc he hl

private theorem reach_trans (hb : b ∈ reach f h S a) : reach f h S b ⊆ reach f h S a :=
  fun _ hc ↦ mem_iInter.mpr fun i ↦ reach_le i.property.1 (mem_iInter.mp hb i) hc

end Basic

variable [CompactSpace A] [T2Space X]

private theorem small_member {ι : Type} [Nonempty ι] {K : ι → Set A}
    (hd : Directed (· ⊇ ·) K) (hc : ∀ i, IsClosed (K i))
    {U : Set A} (hu : IsOpen U) (hs : (⋂ i, K i) ⊆ U) : ∃ i, K i ⊆ U := by
  have hdj : Disjoint Uᶜ (⋂ i, K i) := disjoint_left.mpr fun _ h h' ↦ h (hs h')
  obtain ⟨w, hw⟩ := hu.isClosed_compl.isCompact.elim_finite_subfamily_closed K hc hdj
  obtain ⟨i, hi⟩ := hd.finset_le w
  exact ⟨i, fun _ h ↦ by_contra fun hh ↦ hw.notMem_of_mem_left hh
    (mem_iInter₂.mpr fun j hj ↦ hi j hj h)⟩

omit [TopologicalSpace X] [T2Space X] in
private theorem reach_small (cs : IsClosed S) (ha : a ∈ S)
    {U : Set A} (hu : IsOpen U) (hs : reach f h S a ⊆ U) :
    ∃ C, Cut f h S C ∧ a ∈ C ∧ C ⊆ U := by
  let I := {C : Set A // Cut f h S C ∧ a ∈ C}
  have : Nonempty I := ⟨⟨S, cut_self _ _ cs, ha⟩⟩
  have hd : Directed (· ⊇ ·) (fun i : I ↦ i.val) :=
    fun i j ↦ ⟨⟨i.val ∩ j.val, i.property.1.inter j.property.1,
      i.property.2, j.property.2⟩, inter_subset_left, inter_subset_right⟩
  obtain ⟨i, hi⟩ := small_member hd (fun i ↦ i.property.1.c) hu hs
  exact ⟨i.val, i.property.1, i.property.2, hi⟩

private theorem Cut.neighborhood (cf : Continuous f) (ch : Continuous h) (u : Cut f h S C) :
    ∃ W, IsOpen W ∧ S ⊆ W ∧ ∀ T, IsClosed T → S ⊆ T → T ⊆ W →
      ∃ D, Cut f h T D ∧ C ⊆ D ∧ S ∩ D ⊆ C := by
  let E := {p : A × A | f p.1 = f p.2} ∩ {p | h p.2 ≤ h p.1}
  have ce : IsClosed E := (isClosed_eq (cf.comp continuous_fst) (cf.comp continuous_snd)).inter
    (isClosed_le (ch.comp continuous_snd) (ch.comp continuous_fst))
  have sep : C ×ˢ (S \ C) ⊆ Eᶜ := fun _ hx he ↦
    hx.2.2 (u.down hx.1 hx.2.1 he.1 he.2)
  obtain ⟨U, V, hu, hv, hcu, hdv, he⟩ := generalized_tube_lemma u.c.isCompact
    u.d.isCompact ce.isOpen_compl sep
  have dj : Disjoint U V := disjoint_left.mpr fun x h0 k ↦
    he (show (x, x) ∈ U ×ˢ V from ⟨h0, k⟩) ⟨rfl, le_refl (h x)⟩
  refine ⟨U ∪ V, hu.union hv, fun x hx ↦ ?_, fun T ct hst ht ↦ ?_⟩
  · by_cases h : x ∈ C
    · exact Or.inl (hcu h)
    · exact Or.inr (hdv ⟨hx, h⟩)
  · have eq : T \ V = T ∩ U := by
      ext x
      exact ⟨fun h ↦ ⟨h.1, (ht h.1).resolve_right h.2⟩,
        fun h ↦ ⟨h.1, dj.notMem_of_mem_left h.2⟩⟩
    refine ⟨T ∩ U, ⟨inter_subset_left, eq ▸ ct.sdiff hv, ?_, ?_⟩,
      fun _ hx ↦ ⟨hst (u.sub hx), hcu hx⟩, ?_⟩
    · simpa [sdiff_inter_self_eq_sdiff, inter_comm] using ct.sdiff hu
    · intro x y hx hy heq hle
      exact ⟨hy, (ht hy).resolve_right fun hyv ↦
        he (show (x, y) ∈ U ×ˢ V from ⟨hx.2, hyv⟩) ⟨heq, hle⟩⟩
    · intro x hx
      exact by_contra fun h ↦ dj.notMem_of_mem_left hx.2.2 (hdv ⟨hx.1, h⟩)

private theorem reach_internal (cf : Continuous f) (ch : Continuous h)
    (cs : IsClosed S) (ha : a ∈ S) {C : Set A} (u : Cut f h (reach f h S a) C) (hx : a ∈ C) :
    reach f h S a ⊆ C := by
  obtain ⟨W, hw, hsw, helper⟩ := u.neighborhood cf ch
  obtain ⟨T, ht, hat, htw⟩ := reach_small cs ha hw hsw
  obtain ⟨D, hd, hcd, hrd⟩ := helper T ht.c (reach_le ht hat) htw
  exact fun _ hr ↦ hrd ⟨hr, reach_le (ht.trans hd) (hcd hx) hr⟩

private theorem image_reach_connected (cf : Continuous f) (ch : Continuous h)
    (cs : IsClosed S) (ha : a ∈ S) : IsPreconnected (f '' reach f h S a) := by
  let F := reach f h S a
  have hc : IsClosed F := closed_reach
  rw [isPreconnected_iff_subset_of_fully_disjoint_closed (cf.isClosedMap _ hc)]
  intro U V cu cv hsub hd
  have aux (P Q : Set X) (cp : IsClosed P) (cq : IsClosed Q)
      (cov : f '' F ⊆ P ∪ Q) (dj : Disjoint P Q) (hp : f a ∈ P) : f '' F ⊆ P := by
    have eq : F \ (F ∩ f ⁻¹' P) = F ∩ f ⁻¹' Q := by
      ext x
      constructor
      · intro hx
        exact ⟨hx.1, (cov (mem_image_of_mem _ hx.1)).resolve_left fun h ↦ hx.2 ⟨hx.1, h⟩⟩
      · exact fun hx ↦ ⟨hx.1, fun h ↦ dj.notMem_of_mem_left h.2 hx.2⟩
    have u : Cut f h F (F ∩ f ⁻¹' P) :=
      ⟨inter_subset_left, hc.inter (cp.preimage cf), eq.symm ▸ hc.inter (cq.preimage cf),
        fun x y hx hy he _ ↦ ⟨hy, show f y ∈ P from he ▸ (show f x ∈ P from hx.2)⟩⟩
    exact image_subset_iff.mpr ((reach_internal cf ch cs ha u ⟨self_mem _ _ _ _, hp⟩).trans
      inter_subset_right)
  exact (hsub (mem_image_of_mem f (self_mem _ _ _ _))).imp
    (aux U V cu cv hsub hd) (aux V U cv cu (hsub.trans (union_comm U V).le) hd.symm)

omit [T2Space X] in
private theorem Strong.bump (st : Strong f h S) (cf : Continuous f)
    {V : Set X} (hv : IsOpen V) (hn : (f '' S ∩ V).Nonempty) (ha : a ∈ S \ f ⁻¹' V) :
    (f '' reach f h (S \ f ⁻¹' V) a ∩ closure V).Nonempty := by
  by_contra hmiss
  have cs := st.c.sdiff (hv.preimage cf)
  have hs : reach f h (S \ f ⁻¹' V) a ⊆ f ⁻¹' (closure V)ᶜ :=
    fun _ hx hc ↦ hmiss ⟨_, mem_image_of_mem f hx, hc⟩
  obtain ⟨C, u, hx, hC⟩ :=
    reach_small cs ha (isClosed_closure.isOpen_compl.preimage cf) hs
  have eq : S \ C = ((S \ f ⁻¹' V) \ C) ∪ (S ∩ f ⁻¹' closure V) := by
    ext x
    constructor
    · intro h
      by_cases he : f x ∈ V
      · exact Or.inr ⟨h.1, subset_closure he⟩
      · exact Or.inl ⟨⟨h.1, he⟩, h.2⟩
    · rintro (h | h)
      · exact ⟨h.1.1, h.2⟩
      · exact ⟨h.1, fun e ↦ hC e h.2⟩
  have u' : Cut f h S C := by
    refine ⟨u.sub.trans sdiff_subset, u.c, ?_, ?_⟩
    · rw [eq]
      exact u.d.union (st.c.inter (isClosed_closure.preimage cf))
    · intro x y hx hy he hl
      exact u.down hx ⟨hy, fun h ↦ (u.sub hx).2 (show f x ∈ V from he.symm ▸
        (show f y ∈ V from h))⟩ he hl
  obtain ⟨_, ⟨x, hx', rfl⟩, hfx⟩ := hn
  exact (u.sub (st.all u' ⟨a, hx⟩ hx')).2 hfx

private theorem Strong.surj (st : Strong f h S) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (ch : Continuous h) {K : Set X} (hk : IsCompact K)
    (hp : IsPreconnected K) (hs : K ⊆ f '' S) (ha : a ∈ S ∩ f ⁻¹' K) :
    K ⊆ f '' reach f h (S ∩ f ⁻¹' K) a := by
  let T := S ∩ f ⁻¹' K
  let F := reach f h T a
  by_contra hn
  obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
  obtain ⟨U, V, hu, hv, hU, hV, hd⟩ := SeparatedNhds.of_isCompact_isCompact
    (show IsCompact (f '' F) from closed_reach.isCompact.image cf)
    isCompact_singleton (disjoint_singleton_right.mpr hx')
  have haV : a ∈ S \ f ⁻¹' V :=
    ⟨ha.1, hd.notMem_of_mem_left (hU (mem_image_of_mem _ (self_mem _ _ _ _)))⟩
  let G := reach f h (S \ f ⁻¹' V) a
  have cs := st.c.sdiff (hv.preimage cf)
  have hg : G ⊆ S \ f ⁻¹' V := reach_sub cs haV
  have hgk : f '' G ⊆ K := by
    apply (hi _ _ (closed_reach.isCompact.image cf) (image_reach_connected cf ch cs haV)
      hk hp ⟨f a, mem_image_of_mem _ (self_mem _ _ _ _), ha.2⟩).resolve_right
    intro h
    obtain ⟨y, hy, he⟩ := h hx
    exact (hg hy).2 (hV he)
  have hgt : G ⊆ T := subset_inter (hg.trans sdiff_subset) (image_subset_iff.mp hgk)
  have hgf : G ⊆ F := by
    intro b hb
    exact mem_iInter.mpr fun i ↦ (reach_internal cf ch cs haV
      (i.property.1.restrict closed_reach hgt) ⟨self_mem _ _ _ _, i.property.2⟩ hb).2
  obtain ⟨z, hz, hv'⟩ := st.bump cf hv ⟨x, hs hx, hV rfl⟩ haV
  exact (hd.closure_right hu).notMem_of_mem_left (hU (image_mono hgf hz)) hv'

private def Low (f : A → X) (h : A → ℝ) (S : Set A) (a : A) : Prop :=
  a ∈ S ∧ ∀ b ∈ S, f b = f a → h a ≤ h b

private theorem Strong.reach_low (st : Strong f h S) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (ch : Continuous h) {K : Set X} (hk : IsCompact K)
    (hp : IsPreconnected K) (hs : K ⊆ f '' S) (ha : Low f h S a) (hak : f a ∈ K) :
    Strong f h (reach f h (S ∩ f ⁻¹' K) a) := by
  have cs := st.c.inter (hk.isClosed.preimage cf)
  have hat : a ∈ S ∩ f ⁻¹' K := ⟨ha.1, hak⟩
  refine ⟨closed_reach, ?_⟩
  rintro C u ⟨b, hb⟩
  apply reach_internal cf ch cs hat u
  have hb' := u.sub hb
  obtain ⟨c, hc, he⟩ := st.surj hi cf ch hk hp hs (reach_sub cs hat hb') hak
  have hc' := reach_sub cs hat (reach_trans hb' hc)
  have har := reach_down hc hat he (ha.2 _ hc'.1 he)
  have hrt : reach f h _ b ⊆ reach f h _ a := reach_trans hb'
  exact (reach_internal cf ch cs (reach_sub cs hat hb') (u.restrict closed_reach hrt)
    ⟨self_mem _ _ _ _, hb⟩ har).2

/-- Projection of a nonempty strong subset is preconnected. -/
theorem Strong.image (st : Strong f h S) (cf : Continuous f) (ch : Continuous h)
    (hs : S.Nonempty) : IsPreconnected (f '' S) := by
  obtain ⟨a, ha⟩ := hs
  have heq : reach f h S a = S := Subset.antisymm (reach_sub st.c ha)
    (fun _ hx ↦ mem_iInter.mpr fun i ↦ st.all i.property.1 ⟨a, i.property.2⟩ hx)
  rw [← heq]
  exact image_reach_connected cf ch st.c ha

/-- Points inseparable by downward cuts lie in a common strong subset. -/
theorem exists_strong (cf : Continuous f) (ch : Continuous h) (cs : IsClosed S)
    (ha : a ∈ S) (hb : b ∈ S) (hab : ∀ C, Cut f h S C → (a ∈ C ↔ b ∈ C)) :
    ∃ T ⊆ S, Strong f h T ∧ a ∈ T ∧ b ∈ T := by
  let P := {T : Set A | IsClosed T ∧ a ∈ T ∧ b ∈ T ∧
    ∀ C, Cut f h T C → (a ∈ C ↔ b ∈ C)}
  obtain ⟨T, hts, ⟨ct, hat, hbt, eq⟩, hm⟩ := zorn_ge_nonempty₀ P (by
    intro c hc hd t ht
    have : Nonempty c := ⟨⟨t, ht⟩⟩
    let K := ⋂ i : c, i.val
    have dir : Directed (· ⊇ ·) (fun i : c ↦ i.val) := by
      intro i j
      obtain ⟨k, hk, hi, hj⟩ := hd.directedOn _ i.property _ j.property
      exact ⟨⟨k, hk⟩, hi, hj⟩
    have haK : a ∈ K := mem_iInter.mpr fun i ↦ (hc i.property).2.1
    have hbK : b ∈ K := mem_iInter.mpr fun i ↦ (hc i.property).2.2.1
    have cl := fun i : c ↦ (hc i.property).1
    refine ⟨K, ⟨isClosed_iInter cl, haK, hbK, ?_⟩, fun z hz ↦ iInter_subset _ (⟨z, hz⟩ : c)⟩
    intro C u
    obtain ⟨W, hw, hkw, aux⟩ := u.neighborhood cf ch
    obtain ⟨i, hi⟩ := small_member dir cl hw hkw
    obtain ⟨D, v, hcd, hdc⟩ := aux i.val (cl i) (iInter_subset _ i) hi
    have e := (hc i.property).2.2.2 D v
    exact ⟨fun h ↦ hdc ⟨hbK, e.mp (hcd h)⟩, fun h ↦ hdc ⟨haK, e.mpr (hcd h)⟩⟩)
    S ⟨cs, ha, hb, hab⟩
  refine ⟨T, hts, ⟨ct, ?_⟩, hat, hbt⟩
  rintro C u ⟨x, hx⟩
  by_cases hac : a ∈ C
  · exact hm (y := C) ⟨u.c, hac, (eq C u).mp hac, fun D v ↦ eq D (u.trans v)⟩ u.sub
  · have hbc : b ∉ C := mt (eq C u).mpr hac
    have e : ∀ D, Cut f h (T \ C) D → (a ∈ D ↔ b ∈ D) := by
      intro D v
      have w : Cut f h T (C ∪ D) := by
        refine ⟨union_subset u.sub (v.sub.trans sdiff_subset), u.c.union v.c, ?_, ?_⟩
        · rw [← sdiff_sdiff]
          exact v.d
        · intro x y hxy hy he hl
          by_cases hyc : y ∈ C
          · exact Or.inl hyc
          · exact Or.inr (v.down (hxy.resolve_left
              (fun hx ↦ hyc (u.down hx hy he hl))) ⟨hy, hyc⟩ he hl)
      simpa [hac, hbc] using eq _ w
    have ht := hm (y := T \ C) ⟨u.d, ⟨hat, hac⟩, ⟨hbt, hbc⟩, e⟩ sdiff_subset
    exact ((ht (u.sub hx)).2 hx).elim

private theorem strong_iInter {ι : Type} [Nonempty ι] {K : ι → Set A}
    (cf : Continuous f) (ch : Continuous h)
    (dir : Directed (· ⊇ ·) K) (st : ∀ i, Strong f h (K i)) : Strong f h (⋂ i, K i) := by
  have cl := fun i ↦ (st i).c
  refine ⟨isClosed_iInter cl, ?_⟩
  intro U u hu
  obtain ⟨W, hw, hkw, aux⟩ := u.neighborhood cf ch
  obtain ⟨i, hi⟩ := small_member dir cl hw hkw
  obtain ⟨V, v, huv, hvu⟩ := aux (K i) (cl i) (iInter_subset _ i) hi
  exact fun _ hx ↦ hvu ⟨hx, (st i).all v (hu.mono huv) (mem_iInter.mp hx i)⟩

omit [TopologicalSpace X] [CompactSpace A] [T2Space X] in
private theorem Strong.neg (st : Strong f h S) : Strong f (-h) S := by
  refine ⟨st.c, ?_⟩
  rintro C u ⟨x, hx⟩ y hy
  by_contra hn
  have v : Cut f h S (S \ C) := by
    refine ⟨sdiff_subset, u.d, ?_, ?_⟩
    · simpa [sdiff_sdiff_right_self, inter_eq_self_of_subset_right u.sub] using u.c
    · exact fun a b ha hb he hle ↦ ⟨hb, fun h ↦ ha.2 (u.down h ha.1 he.symm (neg_le_neg hle))⟩
  exact (st.all v ⟨y, hy, hn⟩ (u.sub hx)).2 hx

variable {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
  {g : B → X} {k : B → ℝ} {s : Set A} {t : Set B}

private structure Mixed (f : A → X) (g : B → X) (h : A → ℝ) (k : B → ℝ)
    (s : Set A) (t : Set B) : Prop where
  ps : Strong f h s
  ct : IsClosed t
  pt : IsPreconnected t
  eq : f '' s = g '' t
  r : Hit f g s t {p | h p.1 ≤ k p.2}
  l : Hit f g s t {p | k p.2 ≤ h p.1}

private structure Least (f : A → X) (g : B → X) (h : A → ℝ) (k : B → ℝ)
    (s : Set A) (t : Set B) : Prop extends Mixed f g h k s t where
  ne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b
  min : ∀ u ⊆ s, ∀ v ⊆ t, Mixed f g h k u v → s ⊆ u ∧ t ⊆ v

private theorem Mixed.inter {ι : Type} [Nonempty ι] {p : ι → Set A × Set B}
    (hf : Continuous f) (hg : Continuous g) (ch : Continuous h) (ck : Continuous k)
    (hp : ∀ i, Mixed f g h k (p i).1 (p i).2) (hd : Directed (· ≥ ·) p) :
    Mixed f g h k (⋂ i, (p i).1) (⋂ i, (p i).2) := by
  have ds : Directed (· ⊇ ·) (fun i ↦ (p i).1) := fun i j ↦ by
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.1, hj.1⟩
  have dt : Directed (· ⊇ ·) (fun i ↦ (p i).2) := fun i j ↦ by
    obtain ⟨k, hi, hj⟩ := hd i j
    exact ⟨k, hi.2, hj.2⟩
  have cs := fun i ↦ (hp i).ps.c
  have ct := fun i ↦ (hp i).ct
  have hits (C : Set (A × B)) (hC : IsClosed C)
      (hh : ∀ i, Hit f g (p i).1 (p i).2 C) :
      Hit f g (⋂ i, (p i).1) (⋂ i, (p i).2) C := by
    have dd : Directed (· ⊇ ·) (fun i ↦ (p i).1 ×ˢ (p i).2) := fun i j ↦ by
      obtain ⟨k, hi, hj⟩ := hd i j
      exact ⟨k, prod_mono hi.1 hi.2, prod_mono hj.1 hj.2⟩
    obtain ⟨⟨a, b⟩, h, he, hmem⟩ := meet_iInter dd (fun i ↦ (cs i).prod (ct i))
      ((isClosed_eq (hf.comp continuous_fst) (hg.comp continuous_snd)).inter hC) (fun i ↦ by
        obtain ⟨a, ha, b, hb, he, hmem⟩ := hh i
        exact ⟨(a, b), ⟨ha, hb⟩, he, hmem⟩)
    exact ⟨a, mem_iInter.mpr fun i ↦ (mem_iInter.mp h i).1,
      b, mem_iInter.mpr fun i ↦ (mem_iInter.mp h i).2, he, hmem⟩
  refine ⟨strong_iInter hf ch ds (fun i ↦ (hp i).ps),
    isClosed_iInter ct, connected_iInter dt ct (fun i ↦ (hp i).pt), ?_,
    hits _ (isClosed_le (ch.comp continuous_fst) (ck.comp continuous_snd)) (fun i ↦ (hp i).r),
    hits _ (isClosed_le (ck.comp continuous_snd) (ch.comp continuous_fst)) (fun i ↦ (hp i).l)⟩
  rw [image_iInter_of_directed hf ds cs, image_iInter_of_directed hg dt ct]
  exact iInter_congr (fun i ↦ (hp i).eq)

private theorem mixed_min (hf : Continuous f) (hg : Continuous g)
    (ch : Continuous h) (ck : Continuous k) (m : Mixed f g h k s t)
    (ne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b) :
    ∃ u ⊆ s, ∃ v ⊆ t, Least f g h k u v := by
  let S := {p : Set A × Set B | Mixed f g h k p.1 p.2}
  obtain ⟨⟨u, v⟩, huv, hq, hm⟩ := zorn_ge_nonempty₀ S (by
    intro c hcs hchain y hy
    have : Nonempty c := ⟨⟨y, hy⟩⟩
    have hd : Directed (· ≥ ·) (fun p : c ↦ p.val) := by
      intro i j
      obtain ⟨k, hk, hi, hj⟩ := hchain.directedOn i.val i.property j.val j.property
      exact ⟨⟨k, hk⟩, hi, hj⟩
    refine ⟨(_, _), Mixed.inter hf hg ch ck (fun i ↦ hcs i.property) hd, ?_⟩
    exact fun z hz ↦ ⟨iInter_subset _ (⟨z, hz⟩ : c), iInter_subset _ (⟨z, hz⟩ : c)⟩) (s, t) m
  exact ⟨u, huv.1, v, huv.2, hq, fun a ha b hb ↦ ne a (huv.1 ha) b (huv.2 hb),
    fun p hp q hq' hs ↦ hm (y := (p, q)) hs ⟨hp, hq'⟩⟩

omit [TopologicalSpace X] [CompactSpace A] [T2Space X] [CompactSpace B] [T2Space B] in
private theorem Least.neg (m : Least f g h k s t) : Least f g (-h) (-k) s t := by
  have flip {u : Set A} {v : Set B} (p : Mixed f g h k u v) : Mixed f g (-h) (-k) u v := by
    refine ⟨p.ps.neg, p.ct, p.pt, p.eq, ?_, ?_⟩
    · obtain ⟨a, ha, b, hb, he, hle⟩ := p.l
      exact ⟨a, ha, b, hb, he, neg_le_neg (show k b ≤ h a from hle)⟩
    · obtain ⟨a, ha, b, hb, he, hle⟩ := p.r
      exact ⟨a, ha, b, hb, he, neg_le_neg (show h a ≤ k b from hle)⟩
  refine ⟨flip m.toMixed, fun a ha b hb he e ↦ m.ne a ha b hb he (neg_injective e), ?_⟩
  intro u hu v hv p
  refine m.min u hu v hv ⟨by simpa using p.ps.neg, p.ct, p.pt, p.eq, ?_, ?_⟩
  · obtain ⟨a, ha, b, hb, he, hle⟩ := p.l
    exact ⟨a, ha, b, hb, he, neg_le_neg_iff.mp (show -k b ≤ -h a from hle)⟩
  · obtain ⟨a, ha, b, hb, he, hle⟩ := p.r
    exact ⟨a, ha, b, hb, he, neg_le_neg_iff.mp (show -h a ≤ -k b from hle)⟩

private theorem exists_low (cf : Continuous f) (ch : Continuous h) (cs : IsClosed S)
    {x : X} (hx : x ∈ f '' S) : ∃ a, Low f h S a ∧ f a = x := by
  obtain ⟨b, hb, rfl⟩ := hx
  have ht := (cs.inter (isClosed_singleton (x := f b) |>.preimage cf)).isCompact
  obtain ⟨a, ⟨ha, he⟩, hm⟩ := ht.exists_isMinOn ⟨b, hb, rfl⟩ ch.continuousOn
  exact ⟨a, ⟨ha, fun y hy h ↦ hm ⟨hy, h.trans he⟩⟩, he⟩

private theorem Least.lower (m : Least f g h k s t) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k) :
    ∀ b ∈ t, ∃ a ∈ s, f a = g b ∧ h a ≤ k b := by
  let R := proj g f s {p | h p.2 ≤ k p.1}
  let L := proj g f s {p | k p.1 ≤ h p.2}
  have cr : IsClosed R :=
    closed_proj cg cf m.ps.c (isClosed_le (ch.comp continuous_snd) (ck.comp continuous_fst))
  have cl : IsClosed L :=
    closed_proj cg cf m.ps.c (isClosed_le (ck.comp continuous_fst) (ch.comp continuous_snd))
  have cov : t ⊆ R ∪ L := by
    intro b hb
    obtain ⟨a, ha, he⟩ := m.eq.ge (mem_image_of_mem g hb)
    exact (le_total (h a) (k b)).imp (fun h ↦ ⟨a, ha, he.symm, h⟩)
      (fun h ↦ ⟨a, ha, he.symm, h⟩)
  obtain ⟨a₁, ha₁, b₁, hb₁, e₁, h₁⟩ := m.r
  obtain ⟨a₂, ha₂, b₂, hb₂, e₂, h₂⟩ := m.l
  obtain ⟨b, hb, ⟨a, ha, e, hl⟩, ⟨a', ha', e', hl'⟩⟩ :=
    isPreconnected_closed_iff.mp m.pt R L cr cl cov
      ⟨b₁, hb₁, a₁, ha₁, e₁.symm, h₁⟩ ⟨b₂, hb₂, a₂, ha₂, e₂.symm, h₂⟩
  obtain ⟨x, hx, ex⟩ := exists_low cf ch m.ps.c (mem_image_of_mem f ha)
  have xe := ex.trans e.symm
  have hxb := (hx.2 a ha ex.symm).trans (show h a ≤ k b from hl)
  have trap : ∀ v ⊆ t, IsClosed v → IsPreconnected v → b ∈ v →
      ¬ g '' t ⊆ g '' v → v ⊆ R := by
    intro v hv cv pv hbv hn
    let K := g '' v
    let W := s ∩ f ⁻¹' K
    let U := reach f h W x
    have ck' := cv.isCompact.image cg
    have pk := pv.image _ cg.continuousOn
    have hks : K ⊆ f '' s := (image_mono hv).trans m.eq.ge
    have hxk : f x ∈ K := ⟨b, hbv, xe.symm⟩
    have hxw : x ∈ W := ⟨hx.1, hxk⟩
    have hU : Strong f h U := m.ps.reach_low hi cf ch ck' pk hks hx hxk
    have huw : U ⊆ W := reach_sub (m.ps.c.inter (ck'.isClosed.preimage cf)) hxw
    have eq : f '' U = g '' v := Subset.antisymm
      (image_subset_iff.mpr (huw.trans inter_subset_right)) (m.ps.surj hi cf ch ck' pk hks hxw)
    intro y hy
    obtain ⟨z, hz, ez⟩ := eq.ge (mem_image_of_mem _ hy)
    refine ⟨z, (huw hz).1, ez.symm, ?_⟩
    change h z ≤ k y
    by_contra! hzy
    have mm := m.min U (huw.trans inter_subset_left) v hv
      ⟨hU, cv, pv, eq, ⟨x, self_mem _ _ _ _, b, hbv, xe, hxb⟩, ⟨z, hz, y, hy, ez, hzy.le⟩⟩
    exact hn (image_mono mm.2)
  obtain ⟨v, hv, cv, pv, hbv, hvr, hev⟩ :=
    exists_covering cg m.ct m.pt Subset.rfl cr hb ⟨a, ha, e, hl⟩ trap
  have eq := m.eq.trans (Subset.antisymm hev (image_mono hv))
  have hmt := (m.min s Subset.rfl v hv
    ⟨m.ps, cv, pv, eq, ⟨a, ha, b, hbv, e.symm, hl⟩, ⟨a', ha', b, hbv, e'.symm, hl'⟩⟩).2
  intro y hy
  obtain ⟨z, hz, ez, hzy⟩ := hvr (hmt hy)
  exact ⟨z, hz, ez.symm, hzy⟩

variable [T2Space A] [CompactSpace X]

private theorem Least.impossible (m : Least f g h k s t) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k) :
    False := by
  let R := s ∩ proj f g t {p | h p.1 ≤ k p.2}
  let L := proj f g t {p | k p.2 ≤ h p.1}
  have cr : IsClosed R := m.ps.c.inter
    (closed_proj cf cg m.ct (isClosed_le (ch.comp continuous_fst) (ck.comp continuous_snd)))
  have cl : IsClosed L :=
    closed_proj cf cg m.ct (isClosed_le (ck.comp continuous_snd) (ch.comp continuous_fst))
  have rs : R ⊆ s := inter_subset_left
  have down {x y} (hx : x ∈ R) (hy : y ∈ s) (he : f x = f y) (hl : h y ≤ h x) : y ∈ R := by
    obtain ⟨b, hb, eb, hxb⟩ := hx.2
    exact ⟨hy, b, hb, he.symm.trans eb, hl.trans hxb⟩
  have only {x} (hx : Low f h s x) : x ∉ L := by
    rintro ⟨y, hy, he, hle⟩
    obtain ⟨z, hz, ez, hzy⟩ := m.lower hi cf cg ch ck y hy
    exact m.ne x hx.1 y hy he (le_antisymm ((hx.2 z hz (ez.trans he.symm)).trans hzy) hle)
  have red {x} (hx : x ∈ s) (hn : x ∉ L) : x ∈ R := by
    obtain ⟨b, hb, he⟩ := m.eq.le (mem_image_of_mem _ hx)
    exact ⟨hx, b, hb, he.symm, (le_total (h x) (k b)).resolve_right
      (fun e ↦ hn ⟨b, hb, he.symm, e⟩)⟩
  obtain ⟨x₀, hx₀, _⟩ := m.r
  have hs : ¬ s ⊆ R := by
    intro hs
    obtain ⟨x, hx, hm⟩ := m.ps.c.isCompact.exists_isMaxOn ⟨x₀, hx₀⟩ ch.continuousOn
    obtain ⟨b, hb, he, hxb⟩ := (hs hx).2
    obtain ⟨y, hy, ey, hyb⟩ := m.neg.lower hi cf cg ch.neg ck.neg b hb
    have hy' : k b ≤ h y := neg_le_neg_iff.mp hyb
    exact m.ne x hx b hb he (le_antisymm hxb (hy'.trans (hm hy)))
  -- A smaller strong subset through a fiber minimum cannot have an upper match.
  have pure {a : A} (ha : Low f h s a) {U : Set A} (hu : U ⊆ s) (st : Strong f h U)
      (hau : a ∈ U) (hn : ¬ s ⊆ U) : U ⊆ Lᶜ := by
    rintro z hz ⟨b, hb, he, hzb⟩
    have hkt : f '' U ⊆ g '' t := (image_mono hu).trans m.eq.le
    obtain ⟨v, hv, cv, pv, hbv, e⟩ := lift_through hi cg m.ct m.pt hkt (st.c.isCompact.image cf)
      (st.image cf ch ⟨a, hau⟩) hb ⟨z, hz, he⟩
    obtain ⟨b', hb', eb'⟩ := e.ge (mem_image_of_mem _ hau)
    have hlt : h a ≤ k b' :=
      (le_total _ _).resolve_right fun h ↦ only ha ⟨b', hv hb', eb'.symm, h⟩
    exact hn (m.min U hu v hv ⟨st, cv, pv, e.symm, ⟨a, hau, b', hb', eb'.symm, hlt⟩,
      ⟨z, hz, b, hbv, he, hzb⟩⟩).1
  -- Every nonempty cut inside R must project onto the full common image.
  have full (C : Set A) (u : Cut f h R C) (hne : C.Nonempty) : f '' s ⊆ f '' C := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨a, ha, ea⟩ := exists_low cf ch m.ps.c (mem_image_of_mem _ (rs (u.sub hx)))
    have har := red ha.1 (only ha)
    have hac := u.down hx har ea.symm (ha.2 x (rs (u.sub hx)) ea.symm)
    let D := f '' s
    have cd : IsClosed D := cf.isClosedMap _ m.ps.c
    have pd : IsPreconnected D := m.ps.image cf ch ⟨x, rs (u.sub hx)⟩
    have trap : ∀ K ⊆ D, IsClosed K → IsPreconnected K → f a ∈ K →
        ¬ D ⊆ K → K ⊆ f '' C := by
      intro K hk ck pk hak hn
      let W := s ∩ f ⁻¹' K
      let U := reach f h W a
      have cs : IsClosed W := m.ps.c.inter (ck.preimage cf)
      have haw : a ∈ W := ⟨ha.1, hak⟩
      have hU : Strong f h U := m.ps.reach_low hi cf ch ck.isCompact pk hk ha hak
      have huw : U ⊆ W := reach_sub cs haw
      have hu : U ⊆ s := huw.trans inter_subset_left
      have hau : a ∈ U := self_mem _ _ _ _
      have pure' := pure ha hu hU hau (fun h ↦ hn
        (image_subset_iff.mpr (h.trans (huw.trans inter_subset_right))))
      have hur : U ⊆ R := fun _ hz ↦ red (hu hz) (pure' hz)
      have huc : U ⊆ C :=
        (hU.all (u.restrict hU.c hur) ⟨a, hau, hac⟩).trans inter_subset_right
      exact (m.ps.surj hi cf ch ck.isCompact pk hk haw).trans (image_mono huc)
    obtain ⟨U, _, _, _, _, hU, hcov⟩ := exists_covering continuous_id cd pd
      (show D ⊆ id '' D by simp) (cf.isClosedMap _ u.c) (mem_image_of_mem f ha.1)
      (mem_image_of_mem f hac) (by simpa using trap)
    exact hcov.trans (show id '' U ⊆ f '' C by simpa using hU)
  obtain ⟨a, ha, _⟩ := exists_low cf ch m.ps.c (mem_image_of_mem _ hx₀)
  have har := red ha.1 (only ha)
  have low_mem (C : Set A) (u : Cut f h R C) (hne : C.Nonempty) : a ∈ C := by
    obtain ⟨z, hz, he⟩ := full C u hne (mem_image_of_mem _ ha.1)
    exact u.down hz har he (ha.2 z (rs (u.sub hz)) he)
  let F := reach f h R a
  have hfr : F ⊆ R := reach_sub cr har
  have haf : a ∈ F := self_mem _ _ _ _
  have st : Strong f h F := by
    refine ⟨closed_reach, ?_⟩
    intro C u hne
    apply reach_internal cf ch cr har u
    obtain ⟨W, hw, hfw, aux⟩ := u.neighborhood cf ch
    obtain ⟨T, ht, hat, htw⟩ := reach_small cr har hw hfw
    obtain ⟨D, v, hcd, hdc⟩ := aux T ht.c (reach_le ht hat) htw
    exact hdc ⟨haf, low_mem _ (ht.trans v) (hne.mono hcd)⟩
  have hfl := pure ha (hfr.trans rs) st haf (fun h ↦ hs (h.trans hfr))
  obtain ⟨C, u, hac, hcl⟩ := reach_small cr har cl.isOpen_compl hfl
  have w : Cut f h s C := by
    refine ⟨u.sub.trans rs, u.c, ?_, fun x y hx hy he hl ↦
      u.down hx (down (u.sub hx) hy he hl) he hl⟩
    rw [show s \ C = (R \ C) ∪ (s ∩ L) by
      ext x
      constructor
      · intro hx
        by_cases h : x ∈ L
        · exact Or.inr ⟨hx.1, h⟩
        · exact Or.inl ⟨red hx.1 h, hx.2⟩
      · rintro (h | h)
        · exact ⟨rs h.1, h.2⟩
        · exact ⟨h.1, fun hc ↦ hcl hc h.2⟩]
    exact u.d.union (m.ps.c.inter cl)
  exact hs ((m.ps.all w ⟨a, hac⟩).trans u.sub)

/-- Constant sign on the fiber product when the first domain admits no nontrivial
downward cut and the second is preconnected. -/
theorem Strong.order (st : Strong f h s) (hi : HasNestedSubcontinua X)
    (cf : Continuous f) (cg : Continuous g) (ch : Continuous h) (ck : Continuous k)
    (ct : IsClosed t) (pt : IsPreconnected t) (eq : f '' s = g '' t)
    (hne : ∀ a ∈ s, ∀ b ∈ t, f a = g b → h a ≠ k b)
    {a : A} (ha : a ∈ s) {b : B} (hb : b ∈ t) (he : f a = g b) (hlt : h a < k b) :
    ∀ x ∈ s, ∀ y ∈ t, f x = g y → h x < k y := by
  intro x hx y hy hxy
  by_contra! hn
  obtain ⟨_, _, _, _, m⟩ := mixed_min cf cg ch ck
    ⟨st, ct, pt, eq, ⟨a, ha, b, hb, he, hlt.le⟩, ⟨x, hx, y, hy, hxy, hn⟩⟩ hne
  exact m.impossible hi cf cg ch ck

end Vertical

end TopologyByExample.OpenProblems.TierS.Op0088
