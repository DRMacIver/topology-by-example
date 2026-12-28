/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TraceQSpace
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Countable neighbourhood assignments in the hyperconnected Q-space

The representative lemma gives simultaneous witnesses against
σ-discreteness, a Gδ diagonal and submetacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.TraceQSpace

/-- Record each test together with all the tests at smaller bounds. -/
private noncomputable def cuts (T : Finset Test) : Finset (Set Point) := by
  classical
  exact T.biUnion fun p ↦ (Finset.range (p.2 + 1)).image fun n ↦ cut (p.1, n)

private theorem mem_cuts {p q : Test} {T : Finset Test} (hp : p ∈ T)
    (he : q.1 = p.1) (hle : q.2 ≤ p.2) : cut q ∈ cuts T := by
  classical
  exact Finset.mem_biUnion.mpr ⟨p, hp, Finset.mem_image.mpr
    ⟨q.2, Finset.mem_range.mpr (Nat.lt_succ_of_le hle), by rw [← he]⟩⟩

private theorem bound_tests {ι : Type} {A : Set ι} {M : Set (Set Point)} {T : ι → Finset Test}
    (hd : ∀ ⦃a⦄, a ∈ A → ∀ ⦃b⦄, b ∈ A → a ≠ b →
      Disjoint ((cuts (T a) : Set (Set Point)) \ M) ((cuts (T b) : Set (Set Point)) \ M))
    (C : Tag) :
    ∃ n : ℕ, ∀ a ∈ A, ∀ p ∈ T a, p.1 = C → cut p ∉ M → p.2 < n := by
  classical
  by_cases h : ∃ a ∈ A, ∃ p ∈ T a, p.1 = C ∧ cut p ∉ M
  · obtain ⟨a, ha, p, hp, he, hm⟩ := h
    refine ⟨(T a).sup Prod.snd + 1, fun b hb q hq hqC _ ↦ ?_⟩
    by_cases hab : a = b
    · subst b
      exact Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hq)
    have hlt : q.2 < p.2 := lt_of_not_ge fun hle ↦ disjoint_left.mp (hd ha hb hab)
      ⟨mem_cuts hp rfl le_rfl, hm⟩ ⟨mem_cuts hq (he.trans hqC.symm) hle, hm⟩
    exact hlt.trans (Nat.lt_succ_of_le (Finset.le_sup (f := Prod.snd) hp))
  exact ⟨0, fun a ha p hp he hm ↦ (h ⟨a, ha, p, hp, he, hm⟩).elim⟩

private theorem many (P : Set Tag) (hp : P.Countable) (v : Tag → ℕ)
    (H : Set Point) (hh : H.Countable) :
    𝔠 < #{y | y ∉ H ∧ ∀ A ∈ P, table y A = v A} := by
  let S := {y | y ∉ H ∧ ∀ A ∈ P, table y A = v A}
  apply lt_of_not_ge
  intro h
  have hle : #(H ∪ S : Set Point) ≤ 𝔠 := (mk_union_le _ _).trans
    (add_le_of_le aleph0_le_continuum ((mk_le_aleph0_iff.mpr hh.to_subtype).trans
      aleph0_le_continuum) h)
  obtain ⟨y, hy, he⟩ := outside P hp v _ hle
  exact hy (.inr ⟨fun hm ↦ hy (.inl hm), he⟩)

private theorem representatives {ι : Type} (s : ι → Point) (f : ι → ℕ)
    (U : ι → Set Point) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i, s i ∈ U i)
    (L : ι → Finset Point) (hl : ∀ i, ∀ j ∈ L i, s i ∈ cover j) :
    ∃ (R : Set ι) (S : Set Point), R.Countable ∧ 𝔠 < #S ∧
      (∀ a ∈ R, s a ∉ S) ∧ ∀ b, s b ∈ S → ∃ a ∈ R, f a = f b ∧ s b ∈ U a ∧
        ∀ c ∈ R, ∀ j ∈ L a, j ∈ L c → a = c := by
  classical
  choose T₀ H hh ht₀ hu₀ using fun i ↦ ho i (s i) (hx i)
  let label (j : Point) : Test := (.inl j, 0)
  let T (i : ι) := T₀ i ∪ (L i).image label
  have ht (i : ι) : s i ∈ basic (T i) (H i) := by
    refine ⟨(ht₀ i).1, fun p hp ↦ ?_⟩
    rcases Finset.mem_union.mp hp with h | h
    · exact (ht₀ i).2 p h
    obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp h
    exact hl i j hj
  have hu (i : ι) : basic (T i) (H i) ⊆ U i := fun y hy ↦
    hu₀ i ⟨hy.1, fun p hp ↦ hy.2 _ (Finset.mem_union_left _ hp)⟩
  let E (i : ι) := (cuts (T i)).image (preimage s)
  obtain ⟨X, M, R, hX, _, hR, hrX, _, hd, hc⟩ :=
    Balogh.exists_rawCatalogue f E fun _ ↦ ∅
  let N := {C : Set Point | s ⁻¹' C ∈ M}
  have hd' : ∀ ⦃a⦄, a ∈ R → ∀ ⦃b⦄, b ∈ R → a ≠ b →
      Disjoint ((cuts (T a) : Set (Set Point)) \ N) ((cuts (T b) : Set (Set Point)) \ N) := by
    intro a ha b hb hne
    exact disjoint_left.mpr fun C h₁ h₂ ↦ disjoint_left.mp (hd ha hb hne)
      ⟨Finset.mem_image_of_mem (preimage s) h₁.1, h₁.2⟩
      ⟨Finset.mem_image_of_mem (preimage s) h₂.1, h₂.2⟩
  choose v hv using bound_tests hd'
  let w : Tag → ℕ := fun t ↦ match t with
    | .inl j => if cut (label j) ∈ N then 0 else v t
    | .inr _ => v t
  let P := ⋃ a ∈ R, Prod.fst '' (T a : Set Test)
  have hp : P.Countable := hR.biUnion fun a _ ↦ (T a).countable_toSet.image _
  let K := s '' X ∪ (⋃ a ∈ R, H a) ∪ (⋃ a ∈ R, (L a : Set Point))
  have hk : K.Countable := ((hX.image _).union (hR.biUnion fun a _ ↦ hh a)).union
    (hR.biUnion fun a _ ↦ (L a).countable_toSet)
  let S := {y | y ∉ K ∧ ∀ A ∈ P, table y A = w A}
  refine ⟨R, S, hR, many P hp w K hk, fun a ha hs ↦
    hs.1 (.inl (.inl (mem_image_of_mem s (hrX ha)))), ?_⟩
  intro b hb
  obtain ⟨a, ha, hf, hr⟩ := hc b fun h ↦ hb.1 (.inl (.inl (mem_image_of_mem s h)))
  have prescribed (p : Test) (hpt : p ∈ T a) : table (s b) p.1 = w p.1 :=
    hb.2 _ (mem_iUnion₂.mpr ⟨a, ha, mem_image_of_mem _ hpt⟩)
  have htest (p : Test) (hpt : p ∈ T a) : s b ∉ cut p := by
    by_cases hm : cut p ∈ N
    · have hmem : s ⁻¹' cut p ∈ E a :=
        Finset.mem_image_of_mem (preimage s) (mem_cuts hpt rfl le_rfl)
      exact fun h ↦ (ht a).2 _ hpt ((hr _ hmem hm).mp h)
    have hw : w p.1 = v p.1 := by
      rcases p with ⟨j | A, n⟩
      · exact ite_eq_right hm
      exact rfl
    have hle : bound p ≤ p.2 := by rcases p with ⟨_ | _, _⟩ <;> simp [bound]
    have hvp := hle.trans_lt (hv _ a ha p hpt rfl hm)
    rw [← hw, ← prescribed p hpt] at hvp
    exact fun h ↦ hvp.not_ge h.2
  refine ⟨a, ha, hf, hu a ⟨fun h ↦ hb.1 (.inl (.inr
    (mem_iUnion₂.mpr ⟨a, ha, h⟩))), htest⟩, ?_⟩
  intro c hcR j hja hjc
  have hm {i : ι} (h : j ∈ L i) : label j ∈ T i :=
    Finset.mem_union_right _ (Finset.mem_image_of_mem label h)
  have hnj : s b ≠ j := fun he ↦ hb.1 (.inr
    (mem_iUnion₂.mpr ⟨a, ha, he.symm ▸ hja⟩))
  have hnr : cut (label j) ∉ N := by
    intro h
    have he : w (.inl j) = 0 := ite_eq_left h
    exact htest _ (hm hja) ⟨hnj, ((prescribed _ (hm hja)).trans he).le⟩
  by_contra hne
  exact disjoint_left.mp (hd' ha hcR hne)
    ⟨mem_cuts (hm hja) rfl le_rfl, hnr⟩ ⟨mem_cuts (hm hjc) rfl le_rfl, hnr⟩

/-- Every countable colouring admits a monochromatic pair meeting a
prescribed neighbourhood. -/
theorem pair (f : Point → ℕ) (U : Point → Set Point) (ho : ∀ x, IsOpen (U x))
    (hx : ∀ x, x ∈ U x) : ∃ a b, a ≠ b ∧ f a = f b ∧ b ∈ U a := by
  obtain ⟨R, S, _, hs, hdis, hm⟩ := representatives id f U ho hx (fun _ ↦ ∅) (by simp)
  have hn : S.Nonempty := by
    by_contra h
    apply hs.not_ge
    simp [not_nonempty_iff_eq_empty.mp h]
  obtain ⟨b, hb⟩ := hn
  obtain ⟨a, ha, hf, hu, _⟩ := hm b hb
  exact ⟨a, b, fun e ↦ hdis a ha (e.symm ▸ hb), hf, hu⟩

/-- The Q-space has no countable cover by discrete subspaces. -/
theorem not_sigmaDiscrete : ¬ SigmaDiscreteSpace Point := by
  intro h
  obtain ⟨D, hc, hd⟩ := h.out
  choose f hf using fun x ↦ mem_iUnion.mp (hc.symm.subset (mem_univ x))
  choose U ho hu using fun x ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp (hd (f x)) x (hf x)
  have hx (x : Point) : x ∈ U x := ((hu x).symm.subset (mem_singleton x)).1
  obtain ⟨a, b, hne, he, hb⟩ := pair f U ho hx
  exact hne (mem_singleton_iff.mp ((hu a).subset ⟨hb, he.symm ▸ hf b⟩)).symm

/-- A countable family of neighbourhood assignments has only countably many
representatives on a set too large to distinguish by their membership patterns. -/
theorem not_gdeltaDiagonal : ¬ IsGδ (diagonal Point) := by
  intro h
  obtain ⟨G, hg, he⟩ := h.eq_iInter_nat
  have hU (i : Point × ℕ) : ∃ U : Set Point, IsOpen U ∧ i.1 ∈ U ∧ U ×ˢ U ⊆ G i.2 := by
    have hm := mem_iInter.mp (he ▸ mem_diagonal i.1) i.2
    obtain ⟨A, ha, B, hb, hs⟩ := mem_nhds_prod_iff.mp ((hg _).mem_nhds hm)
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp (Filter.inter_mem ha hb)
    exact ⟨U, ho, hx, fun p hp ↦ hs ⟨(hu hp.1).1, (hu hp.2).2⟩⟩
  choose U ho hx hu using hU
  obtain ⟨R, S, hr, hs, _, hm⟩ :=
    representatives Prod.fst Prod.snd U ho hx (fun _ ↦ ∅) (by simp)
  let code (x : S) := {a : R | x.val ∈ U a.val}
  have hi : Injective code := by
    intro x y hxy
    apply Subtype.ext
    change (x.val, y.val) ∈ diagonal Point
    rw [he]
    refine mem_iInter.mpr fun n ↦ ?_
    obtain ⟨a, ha, hf, hx', _⟩ := hm (x.val, n) x.property
    have hy' : y.val ∈ U a := (Set.ext_iff.mp hxy ⟨a, ha⟩).mp hx'
    exact (show a.2 = n from hf) ▸ hu a ⟨hx', hy'⟩
  apply hs.not_ge
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr hr.to_subtype)

/-- Every sequence of open refinements of the point-column cover has a point
belonging to infinitely many members at every stage. -/
theorem not_submetacompact : ¬SubmetacompactSpace Point := by
  classical
  intro h
  have hc : ⋃₀ range cover = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨cover x, mem_range_self x, mem_cover x⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover (range cover) (forall_mem_range.mpr cover_open) hc
  choose n hn using hf
  choose W hw hm using fun x ↦ Refinements.member (hv (n x)).cover x
  have hlabel (U : Set Point) : ∃ j, (∃ x, W x = U) → U ⊆ cover j := by
    by_cases hh : ∃ x, W x = U
    · obtain ⟨x, rfl⟩ := hh
      obtain ⟨_, ⟨j, rfl⟩, hs⟩ := (hv (n x)).refines _ (hw x)
      exact ⟨j, fun _ ↦ hs⟩
    exact ⟨Classical.arbitrary _, fun he ↦ (hh he).elim⟩
  choose label hl using hlabel
  let f (i : Point × ℕ) := Nat.pair (n i.1) i.2
  let U (i : Point × ℕ) := W i.1
  let L (i : Point × ℕ) := ({label (U i)} : Finset Point)
  have hL (i : Point × ℕ) : ∀ j ∈ L i, i.1 ∈ cover j := by
    intro j hj
    obtain rfl := Finset.mem_singleton.mp hj
    exact hl _ ⟨i.1, rfl⟩ (hm i.1)
  obtain ⟨R, S, _, hs, _, he⟩ := representatives Prod.fst f U
    (fun i ↦ (hv _).isOpen _ (hw i.1)) (fun i ↦ hm i.1) L hL
  have hne : S.Nonempty := by
    by_contra h
    apply hs.not_ge
    simp [not_nonempty_iff_eq_empty.mp h]
  obtain ⟨y, hy⟩ := hne
  choose a ha hfa hya hd using fun m ↦ he (y, m) hy
  have hn' (m : ℕ) : n (a m).1 = n y ∧ (a m).2 = m := Nat.pair_eq_pair.mp (hfa m)
  have hi : Injective (fun m ↦ U (a m)) := by
    intro m k hmk
    have heq := hd m _ (ha k) _ (Finset.mem_singleton_self (label (U (a m))))
      (Finset.mem_singleton.mpr (congrArg label hmk))
    exact (hn' m).2.symm.trans ((congrArg Prod.snd heq).trans (hn' k).2)
  apply infinite_range_of_injective hi
  refine (hn y).subset ?_
  rintro _ ⟨m, rfl⟩
  exact ⟨(hn' m).1 ▸ hw (a m).1, hya m⟩

private theorem same_pattern {S : Set Point} (hs : 𝔠 < #S) (f : Point → ℕ)
    {R : Set (Point × Point)} (hr : R.Countable) (V : Point × Point → Set Point) :
    ∃ x ∈ S, ∃ y ∈ S, x ≠ y ∧ f x = f y ∧ ∀ a ∈ R, y ∈ V a → x ∈ V a := by
  let code (x : S) := (f x, {a : R | x.val ∈ V a.val})
  have hn : ¬Injective code := by
    intro hi
    apply hs.not_ge
    refine (mk_le_of_injective hi).trans ?_
    rw [mk_prod, lift_id, lift_id, mk_nat]
    refine mul_le_of_le aleph0_le_continuum aleph0_le_continuum ?_
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero (mk_le_aleph0_iff.mpr hr.to_subtype)
  obtain ⟨x, y, he, hne⟩ := not_injective_iff.mp hn
  exact ⟨x, x.property, y, y.property, fun h ↦ hne (Subtype.ext h), congrArg Prod.fst he,
    fun a ha ↦ (Set.ext_iff.mp (congrArg Prod.snd he) ⟨a, ha⟩).mpr⟩

/-- Some pair of distinct points of the same colour has its assigned
neighbourhoods meeting within that colour. -/
theorem intersect_pair (f : Point → ℕ) (U V : Point × Point → Set Point)
    (hu : ∀ p, IsOpen (U p)) (hv : ∀ p, IsOpen (V p))
    (h₁ : ∀ p, p.1 ∈ U p) (h₂ : ∀ p, p.2 ∈ V p) :
    ∃ a : Point × Point, a.1 ≠ a.2 ∧ f a.1 = f a.2 ∧
      ∃ x ∈ U a ∩ V a, f x = f a.1 := by
  classical
  choose T₁ H₁ hh₁ ht₁ hs₁ using fun p ↦ hu p p.1 (h₁ p)
  choose T₂ H₂ hh₂ ht₂ hs₂ using fun p ↦ hv p p.2 (h₂ p)
  let T (p : Point × Point) := T₁ p ∪ T₂ p
  let col (p : Point × Point) := (f p.1, f p.2, decide (p.1 = p.2))
  let E (p : Point × Point) :=
    (cuts (T p)).image (preimage (Prod.fst : Point × Point → Point)) ∪
    (cuts (T p)).image (preimage (Prod.snd : Point × Point → Point))
  obtain ⟨X, M, R, hX, _, hr, _, _, hd, hc⟩ :=
    Balogh.exists_rawCatalogue (fun p ↦ Encodable.encode (col p)) E fun _ ↦ ∅
  let N := {C : Set Point | (Prod.fst : Point × Point → Point) ⁻¹' C ∈ M ∧
    (Prod.snd : Point × Point → Point) ⁻¹' C ∈ M}
  have left {p} {C : Set Point} (h : C ∈ cuts (T p)) : Prod.fst ⁻¹' C ∈ E p :=
    Finset.mem_union_left _ (Finset.mem_image_of_mem _ h)
  have right {p} {C : Set Point} (h : C ∈ cuts (T p)) : Prod.snd ⁻¹' C ∈ E p :=
    Finset.mem_union_right _ (Finset.mem_image_of_mem _ h)
  have hd' : ∀ ⦃a⦄, a ∈ R → ∀ ⦃b⦄, b ∈ R → a ≠ b →
      Disjoint ((cuts (T a) : Set (Set Point)) \ N) ((cuts (T b) : Set (Set Point)) \ N) := by
    intro a ha b hb hne
    refine disjoint_left.mpr fun C h₁ h₂ ↦ h₁.2 ⟨?_, ?_⟩
    · exact by_contra fun h ↦ disjoint_left.mp (hd ha hb hne)
        ⟨left h₁.1, h⟩ ⟨left h₂.1, h⟩
    exact by_contra fun h ↦ disjoint_left.mp (hd ha hb hne)
      ⟨right h₁.1, h⟩ ⟨right h₂.1, h⟩
  choose v hval using bound_tests hd'
  let P := ⋃ a ∈ R, Prod.fst '' (T a : Set Test)
  have hp : P.Countable := hr.biUnion fun a _ ↦ (T a).countable_toSet.image _
  let K := Prod.fst '' X ∪ (⋃ a ∈ R, H₁ a ∪ H₂ a)
  have hk : K.Countable := (hX.image _).union (hr.biUnion fun a _ ↦ (hh₁ a).union (hh₂ a))
  let S := {y | y ∉ K ∧ ∀ A ∈ P, table y A = v A}
  obtain ⟨x, hx, y, hy, hne, hf, hpat⟩ := same_pattern (many _ hp v _ hk) f hr V
  obtain ⟨a, ha, he, hagree⟩ := hc (x, y) fun h ↦ hx.1 (.inl (mem_image_of_mem Prod.fst h))
  have he' : col a = col (x, y) := Encodable.encode_injective he
  have hax : f a.1 = f x := congrArg Prod.fst he'
  have hay : f a.2 = f y := congrArg (fun p ↦ p.2.1) he'
  have hneq : a.1 ≠ a.2 := by
    have hh : decide (a.1 = a.2) = decide (x = y) := congrArg (fun p ↦ p.2.2) he'
    simpa [hne] using hh
  have hgood {z : Point} (hz : z ∈ S) {p : Test} (ht : p ∈ T a) (hn : cut p ∉ N) :
      z ∉ cut p := by
    have hle : bound p ≤ p.2 := by rcases p with ⟨_ | _, _⟩ <;> simp [bound]
    have hlt := hle.trans_lt (hval _ a ha p ht rfl hn)
    have hp' : p.1 ∈ P := mem_iUnion₂.mpr ⟨a, ha, mem_image_of_mem _ ht⟩
    rw [← hz.2 p.1 hp'] at hlt
    exact fun h ↦ hlt.not_ge h.2
  refine ⟨a, hneq, hax.trans (hf.trans hay.symm), x, ⟨hs₁ a ⟨?_, ?_⟩,
    hpat a ha (hs₂ a ⟨?_, ?_⟩)⟩, hax.symm⟩
  · exact fun h ↦ hx.1 (.inr (mem_iUnion₂.mpr ⟨a, ha, .inl h⟩))
  · intro p hpt
    have hm : p ∈ T a := Finset.mem_union_left _ hpt
    by_cases hn : cut p ∈ N
    · exact fun h ↦ (ht₁ a).2 p hpt
        ((hagree _ (left (mem_cuts hm rfl le_rfl)) hn.1).mp h)
    exact hgood hx hm hn
  · exact fun h ↦ hy.1 (.inr (mem_iUnion₂.mpr ⟨a, ha, .inr h⟩))
  intro p hpt
  have hm : p ∈ T a := Finset.mem_union_right _ hpt
  by_cases hn : cut p ∈ N
  · exact fun h ↦ (ht₂ a).2 p hpt
      ((hagree _ (right (mem_cuts hm rfl le_rfl)) hn.2).mp h)
  exact hgood hy hm hn

/-- No countable family of Hausdorff subspaces covers this space. -/
theorem no_hausdorff_cover (D : ℕ → Set Point) (hc : (⋃ n, D n) = univ)
    (hd : ∀ n, T2Space (D n)) : False := by
  classical
  choose f hf using fun x ↦ mem_iUnion.mp (hc.symm.subset (mem_univ x))
  have sep (p : Point × Point) : ∃ U V : Set Point, IsOpen U ∧ IsOpen V ∧ p.1 ∈ U ∧
      p.2 ∈ V ∧ (p.1 ≠ p.2 → f p.1 = f p.2 → ∀ z ∈ U ∩ V, f z ≠ f p.1) := by
    by_cases h : p.1 ≠ p.2 ∧ f p.1 = f p.2
    · let a : D (f p.1) := ⟨p.1, hf p.1⟩
      let b : D (f p.1) := ⟨p.2, h.2.symm ▸ hf p.2⟩
      have := hd (f p.1)
      obtain ⟨G, H, hg, hh, ha, hb, hdis⟩ := t2_separation
        (show a ≠ b from fun e ↦ h.1 (congrArg Subtype.val e))
      obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp hg
      obtain ⟨V, hv, he'⟩ := isOpen_induced_iff.mp hh
      rw [← he] at ha hdis
      rw [← he'] at hb hdis
      refine ⟨U, V, hu, hv, ha, hb, fun _ _ z hz hze ↦ ?_⟩
      let w : D (f p.1) := ⟨z, hze ▸ hf z⟩
      exact disjoint_left.mp hdis (show w ∈ Subtype.val ⁻¹' U from hz.1) hz.2
    exact ⟨univ, univ, isOpen_univ, isOpen_univ, mem_univ _, mem_univ _,
      fun h₁ h₂ ↦ (h ⟨h₁, h₂⟩).elim⟩
  choose U V hu hv h₁ h₂ hsep using sep
  obtain ⟨a, ha, he, x, hx, hfx⟩ := intersect_pair f U V hu hv h₁ h₂
  exact hsep a ha he x hx hfx

/-- In particular the space is not countable-dimensional. -/
theorem not_countableDimensional : ¬CountableDimensionalSpace Point := by
  rintro ⟨D, hc, hd⟩
  have : T1Space Point := ⟨fun x ↦ CountableSetsClosed.out _ (countable_singleton x)⟩
  refine no_hausdorff_cover D hc fun n ↦ ⟨fun x y hxy ↦ ?_⟩
  have hb := zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp (hd n)
  obtain ⟨C, ho, hx, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ ({y}ᶜ : Set (D n)) from hxy) isClosed_singleton.isOpen_compl
  exact ⟨C, Cᶜ, ho.isOpen, ho.isClosed.isOpen_compl, hx, fun hy ↦ hs hy rfl, disjoint_compl_right⟩

end TopologyByExample.TraceQSpace
