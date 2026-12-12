/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Order.Ideal
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# Separable subspaces of Rosenthal compacta

Every subspace of countable cellularity in a Rosenthal compactum is separable. This
gives both TBE-OP-0602 and TBE-OP-2195. For background see S. Todorčević, *Compact
subsets of the first Baire class*, J. Amer. Math. Soc. 12 (1999), 1179–1212, and
his presentation *Dense metrizability* (Prague, July 25, 2022), first application.
We give a direct proof using countable selections of open sets and Baire category
on the parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Topology TopologicalSpace Cardinal Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0602

variable {Y Z : Type} [TopologicalSpace Y]

/-- The form of countable cellularity used in the two selections. -/
private def Ccc (Y : Type) [TopologicalSpace Y] : Prop :=
  ∀ S : Set (Set Y), (∀ W ∈ S, IsOpen W ∧ W.Nonempty) → S.PairwiseDisjoint id → S.Countable

/-- A countable subfamily meets every open set meeting the given family. -/
private theorem sample {ι : Type} (hc : Ccc Y) (U : ι → Set Y) (ho : ∀ i, IsOpen (U i)) :
    ∃ C : Set ι, C.Countable ∧ ∀ W, IsOpen W →
      ∀ i, (W ∩ U i).Nonempty → ∃ j ∈ C, (W ∩ U j).Nonempty := by
  classical
  let good (W : Set Y) := IsOpen W ∧ W.Nonempty ∧ ∃ i, W ⊆ U i
  let F := {S : Set (Set Y) | (∀ W ∈ S, good W) ∧ S.PairwiseDisjoint id}
  obtain ⟨S, hS⟩ : ∃ S, Maximal (· ∈ F) S := by
    apply zorn_subset F
    intro c hcf hch
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun T hT ↦ subset_sUnion_of_mem hT⟩
    · rintro W ⟨T, hT, hW⟩
      exact (hcf hT).1 W hW
    · rintro W ⟨T, hT, hW⟩ V ⟨R, hR, hV⟩ hne
      rcases hch.total hT hR with h | h
      · exact (hcf hR).2 (h hW) hV hne
      · exact (hcf hT).2 hW (h hV) hne
  have hp := hS.1.1
  have : Countable S :=
    (hc S (fun W hW ↦ ⟨(hp W hW).1, (hp W hW).2.1⟩) hS.1.2).to_subtype
  choose f hf using fun W : S ↦ (hp W W.property).2.2
  refine ⟨range f, countable_range f, ?_⟩
  intro W hW i hi
  let V := W ∩ U i
  have hv : good V := ⟨hW.inter (ho i), hi, i, inter_subset_right⟩
  by_contra h
  have hd : ∀ R ∈ S, Disjoint V R := by
    intro R hR
    exact disjoint_left.2 fun y hy hyR ↦
      h ⟨f ⟨R, hR⟩, mem_range_self _, y, hy.1, hf ⟨R, hR⟩ hyR⟩
  have hins : insert V S ∈ F := by
    refine ⟨?_, hS.1.2.insert fun R hR _ ↦ hd R hR⟩
    rintro R (rfl | hR)
    · exact hv
    · exact hp R hR
  obtain ⟨y, hy⟩ := hi
  exact disjoint_left.1 (hd V (hS.2 hins (subset_insert V S) (mem_insert V S))) hy hy

/-- Some parameter in both specified sets gives an open test meeting the region. -/
private def hits (U : Z → Set Y) (A B : Set Z) (W : Set Y) : Prop :=
  ∃ z ∈ A, z ∈ B ∧ (W ∩ U z).Nonempty

variable [TopologicalSpace Z]

section Selection

variable [SecondCountableTopology Z]

/-- Stabilize the open tests detectable in each basic set, simultaneously for all
open regions in the space of countable cellularity. -/
private theorem stabilize (hc : Ccc Y) (U : Z → Set Y) (ho : ∀ z, IsOpen (U z))
    (A : Set Y → Set Z) (ha : Antitone A) :
    ∃ D : Set Y, D.Countable ∧ ∀ D' : Set Y, D'.Countable →
      ∀ B ∈ countableBasis Z, ∀ W, IsOpen W → hits U (A D) B W → hits U (A D') B W := by
  let I := {D : Set Y // D.Countable}
  let bad (B : countableBasis Z) (i : I) :=
    interior {y | ∀ z ∈ A i.val, z ∈ B.val → y ∉ U z}
  choose C hC hmeet using fun B ↦ sample hc (bad B) (fun _ ↦ isOpen_interior)
  let D := ⋃ B, ⋃ i ∈ C B, i.val
  have hD : D.Countable := countable_iUnion fun B ↦ (hC B).biUnion fun i _ ↦ i.property
  refine ⟨D, hD, ?_⟩
  rintro D' hD' B hB W hW ⟨z, hz, hzB, hwz⟩
  by_contra hno
  let b : countableBasis Z := ⟨B, hB⟩
  have hbad : W ⊆ bad b ⟨D', hD'⟩ :=
    hW.subset_interior_iff.2 fun y hy t ht htB hyt ↦ hno ⟨t, ht, htB, y, hy, hyt⟩
  obtain ⟨y, hy⟩ := hwz
  obtain ⟨i, hi, x, ⟨-, hx⟩, hxi⟩ :=
    hmeet b _ (hW.inter (ho z)) ⟨D', hD'⟩ ⟨y, hy, hbad hy.1⟩
  have hsub : i.val ⊆ D := fun _ h ↦ mem_iUnion.2 ⟨b, mem_iUnion₂.2 ⟨i, hi, h⟩⟩
  exact interior_subset hxi z (ha hsub hz) hzB hx

/-- Thin the stabilized parameter set while preserving every basic test. -/
private theorem thin (hc : Ccc Y) (U : Z → Set Y) (ho : ∀ z, IsOpen (U z)) (A : Set Z) :
    ∃ C : Set Z, C.Countable ∧ C ⊆ A ∧ ∀ B ∈ countableBasis Z,
      ∀ W, IsOpen W → hits U A B W → hits U C B W := by
  let I (B : countableBasis Z) := ↥(A ∩ B.val)
  choose S hS hmeet using fun B ↦
    sample hc (fun z : I B ↦ U z.val) (fun z ↦ ho z.val)
  let C := ⋃ B, Subtype.val '' S B
  refine ⟨C, countable_iUnion fun B ↦ (hS B).image _, ?_, ?_⟩
  · intro z hz
    obtain ⟨B, t, -, rfl⟩ := mem_iUnion.1 hz
    exact t.property.1
  · rintro B hB W hW ⟨z, hz, hzB, hw⟩
    let b : countableBasis Z := ⟨B, hB⟩
    obtain ⟨t, ht, htW⟩ := hmeet b W hW ⟨z, hz, hzB⟩ hw
    exact ⟨t.val, mem_iUnion.2 ⟨b, t, ht, rfl⟩, t.property.2, htW⟩

/-- A common refining sequence detects the same basic neighborhoods on both sides. -/
private theorem synchronize (U : Z → Set Y) (ho : ∀ z, IsOpen (U z))
    (C L : Set Z) (hstart : ∃ z ∈ C, (U z).Nonempty)
    (hsync : ∀ B ∈ countableBasis Z, ∀ W, IsOpen W → (hits U C B W ↔ hits U L B W)) :
    ∃ E ⊆ C, ∃ F ⊆ L, E.Nonempty ∧ closure E = closure F ∧
      ∀ s : Finset E, ∃ y, ∀ z ∈ s, y ∈ U z.val := by
  classical
  obtain ⟨z₀, hz₀, h₀⟩ := hstart
  let R := {W : Set Y // IsOpen W ∧ W.Nonempty}
  let p : Rᵒᵈ := OrderDual.toDual (α := R) ⟨U z₀, ho z₀, h₀⟩
  let reg (q : Rᵒᵈ) := (OrderDual.ofDual q).val
  let pos (A B : Set Z) (W : Set Y) := ∃ z ∈ A, z ∈ B ∧ W ⊆ U z
  let decideAt (B : Set Z) (q : Rᵒᵈ) :=
    (pos C B (reg q) ∧ pos L B (reg q)) ∨
      (¬hits U C B (reg q) ∧ ¬hits U L B (reg q))
  have hcof : ∀ B ∈ countableBasis Z, IsCofinal {q | decideAt B q} := by
    intro B hB q
    have hq : IsOpen (reg q) := (OrderDual.ofDual q).property.1
    by_cases h : hits U C B (reg q)
    · obtain ⟨z, hz, hzB, y, hy⟩ := h
      obtain ⟨t, ht, htB, hne⟩ :=
        (hsync B hB _ (hq.inter (ho z))).1 ⟨z, hz, hzB, y, hy, hy.2⟩
      let r : R := ⟨(reg q ∩ U z) ∩ U t, (hq.inter (ho z)).inter (ho t), hne⟩
      exact ⟨OrderDual.toDual r, Or.inl
        ⟨⟨z, hz, hzB, fun _ hm ↦ hm.1.2⟩, ⟨t, ht, htB, inter_subset_right⟩⟩,
        show r.val ⊆ reg q from fun _ hm ↦ hm.1.1⟩
    · exact ⟨q, Or.inr ⟨h, mt (hsync B hB _ hq).2 h⟩, le_rfl⟩
  let D : countableBasis Z → Order.Cofinal Rᵒᵈ :=
    fun b ↦ ⟨_, hcof b.val b.property⟩
  let W (n : ℕ) := reg (Order.sequenceOfCofinals p D n)
  have hne (n : ℕ) : (W n).Nonempty :=
    (OrderDual.ofDual (Order.sequenceOfCofinals p D n)).property.2
  have hanti : Antitone W := fun _ _ h ↦ Order.sequenceOfCofinals.monotone p D h
  let pick (A : Set Z) := {z ∈ A | ∃ n, W n ⊆ U z}
  have agree : ∀ B ∈ countableBasis Z,
      ((B ∩ pick C).Nonempty ↔ (B ∩ pick L).Nonempty) := by
    intro B hB
    let b : countableBasis Z := ⟨B, hB⟩
    let n := Encodable.encode b + 1
    have hdec : (pos C B (W n) ∧ pos L B (W n)) ∨
        (¬hits U C B (W n) ∧ ¬hits U L B (W n)) :=
      Order.sequenceOfCofinals.encode_mem p D b
    rcases hdec with ⟨⟨z, hz, hzB, hzw⟩, ⟨t, ht, htB, htw⟩⟩ | ⟨hC, hL⟩
    · exact iff_of_true ⟨z, hzB, hz, n, hzw⟩ ⟨t, htB, ht, n, htw⟩
    · have hit (A : Set Z) : (B ∩ pick A).Nonempty → hits U A B (W n) := by
        rintro ⟨z, hzB, hz, m, hm⟩
        obtain ⟨y, hy⟩ := hne (max n m)
        exact ⟨z, hz, hzB, y, hanti (le_max_left _ _) hy, hm (hanti (le_max_right _ _) hy)⟩
      exact iff_of_false (mt (hit C) hC) (mt (hit L) hL)
  refine ⟨pick C, fun _ h ↦ h.1, pick L, fun _ h ↦ h.1, ⟨z₀, hz₀, 0, subset_rfl⟩, ?_, ?_⟩
  · have sub (A G : Set Z) (hAG : ∀ B ∈ countableBasis Z,
        (B ∩ A).Nonempty → (B ∩ G).Nonempty) : closure A ⊆ closure G := by
      intro z hz
      apply mem_closure_iff.2
      intro O hO hzO
      obtain ⟨B, hB, hzB, hBO⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open hzO hO
      obtain ⟨t, htB, htG⟩ :=
        hAG B hB (mem_closure_iff.1 hz B (isOpen_of_mem_countableBasis hB) hzB)
      exact ⟨t, hBO htB, htG⟩
    exact Subset.antisymm (sub _ _ fun B h ↦ (agree B h).1) (sub _ _ fun B h ↦ (agree B h).2)
  · intro s
    choose m hm using fun z : pick C ↦ z.property.2
    obtain ⟨y, hy⟩ := hne (s.sup m)
    exact ⟨y, fun z hz ↦ hm z (hanti (Finset.le_sup hz) hy)⟩

end Selection

variable {M : Type} [TopologicalSpace M] [NormalSpace M]

/-- A pointwise limit of continuous maps cannot separate two sets with the
same nonempty closure into disjoint closed sets. -/
private theorem baire_obstruction [PolishSpace Z] (g : Z → M)
    (hlim : ∃ f : ℕ → Z → M, (∀ n, Continuous (f n)) ∧
      ∀ z, Tendsto (fun n ↦ f n z) atTop (𝓝 (g z)))
    {E F : Set Z} (hne : E.Nonempty) (heq : closure E = closure F)
    {V S : Set M} (hs : IsClosed S) (hv : IsOpen V) (hsv : S ⊆ V)
    (he : ∀ z ∈ E, g z ∈ S) (hf : ∀ z ∈ F, g z ∉ V) : False := by
  obtain ⟨f, hc, ht⟩ := hlim
  obtain ⟨B, hb, hsb, hbv⟩ := normal_exists_closure_subset hs hv hsv
  obtain ⟨A, ha, hsa, hab⟩ := normal_exists_closure_subset hs hb hsb
  let H := closure E
  have : PolishSpace H := isClosed_closure.polishSpace
  have : Nonempty H := (hne.mono subset_closure).to_subtype
  let G (i : Bool) := if i then closure B else Aᶜ
  have hG (i : Bool) : IsClosed (G i) := by
    cases i
    · exact ha.isClosed_compl
    · exact isClosed_closure
  let T (p : Bool × ℕ) : Set H :=
    ⋂ n ≥ p.2, (fun z : H ↦ f n z.val) ⁻¹' G p.1
  have hclosed (p) : IsClosed (T p) :=
    isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
      (hG p.1).preimage ((hc n).comp continuous_subtypeVal)
  have hcover : ⋃ p, T p = Set.univ := by
    apply eq_univ_of_forall
    intro z
    have hevent : ∃ i, ∀ᶠ n in atTop, f n z.val ∈ G i := by
      by_cases h : g z.val ∈ B
      · exact ⟨true, (ht z.val).eventually (eventually_mem_set.2 (hb.mem_nhds h))
          |>.mono fun _ hn ↦ subset_closure hn⟩
      · have h' : g z.val ∈ (closure A)ᶜ := fun ha' ↦ h (hab ha')
        exact ⟨false, ((ht z.val).eventually
          (eventually_mem_set.2 (isClosed_closure.isOpen_compl.mem_nhds h'))).mono
          fun _ hn hmem ↦ hn (subset_closure hmem)⟩
    obtain ⟨i, hi⟩ := hevent
    obtain ⟨n, hn⟩ := eventually_atTop.1 hi
    exact mem_iUnion.2 ⟨(i, n), mem_iInter₂.2 hn⟩
  obtain ⟨p, z, hz⟩ := nonempty_interior_of_iUnion_of_closed hclosed hcover
  obtain ⟨W, hW, hw⟩ := isOpen_induced_iff.1
    (show IsOpen (interior (T p)) from isOpen_interior)
  have hzW : z.val ∈ W := show z ∈ Subtype.val ⁻¹' W from hw.symm ▸ hz
  have hgt (t : Z) (hth : t ∈ H) (htw : t ∈ W) : g t ∈ G p.1 := by
    have hm : (⟨t, hth⟩ : H) ∈ interior (T p) := hw ▸ (show t ∈ W from htw)
    have hmem : (⟨t, hth⟩ : H) ∈ T p := interior_subset hm
    exact (hG p.1).mem_of_tendsto (ht t) (eventually_atTop.2 ⟨p.2, mem_iInter₂.1 hmem⟩)
  rcases p with ⟨i, n⟩
  cases i
  · obtain ⟨t, htw, het⟩ := mem_closure_iff.1 z.property W hW hzW
    exact hgt t (subset_closure het) htw (hsa (he t het))
  · have hzF : z.val ∈ closure F := heq ▸ z.property
    obtain ⟨t, htw, hft⟩ := mem_closure_iff.1 hzF W hW hzW
    have hth : t ∈ closure E := heq.symm ▸ subset_closure hft
    exact hf t hft (hbv (hgt t hth htw))

variable {K : Type} [TopologicalSpace K]

section Compact

variable [CompactSpace K]

omit [TopologicalSpace Y] [TopologicalSpace Z] in
/-- A countable list of finite-intersection witnesses suffices for all compatible
subfamilies of the countably many tests, after taking the closure in the compactum. -/
private theorem realize (j : Y → K) (U : Z → Set Y) (T : Z → Set K)
    (ht : ∀ z, IsClosed (T z)) (hu : ∀ z, MapsTo j (U z) (T z))
    {C : Set Z} (hc : C.Countable) :
    ∃ D : Set Y, D.Countable ∧ ∀ E ⊆ C, (∀ s : Finset E, ∃ y, ∀ z ∈ s, y ∈ U z.val) →
      ∃ g ∈ closure (j '' D), ∀ z ∈ E, g ∈ T z := by
  classical
  have : Countable C := hc.to_subtype
  let I := {s : Finset C // ∃ y, ∀ z ∈ s, y ∈ U z.val}
  choose f hf using fun i : I ↦ i.property
  refine ⟨range f, countable_range f, ?_⟩
  intro E hE he
  let e : E → C := fun z ↦ ⟨z.val, hE z.property⟩
  have hk : IsCompact (closure (j '' range f)) := isClosed_closure.isCompact
  have hfin (s : Finset E) :
      (closure (j '' range f) ∩ ⋂ z ∈ s, T z.val).Nonempty := by
    obtain ⟨y, hy⟩ := he s
    have hm : ∀ z ∈ s.image e, y ∈ U z.val := by
      intro z hz
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.1 hz
      exact hy t ht
    let i : I := ⟨s.image e, y, hm⟩
    exact ⟨j (f i), subset_closure (mem_image_of_mem j (mem_range_self i)),
      mem_iInter₂.2 fun z hz ↦ hu z.val (hf i (e z) (Finset.mem_image_of_mem e hz))⟩
  obtain ⟨g, hg, hgt⟩ := hk.inter_iInter_nonempty
    (fun z : E ↦ T z.val) (fun z ↦ ht z.val) hfin
  exact ⟨g, hg, fun z hz ↦ mem_iInter.1 hgt ⟨z, hz⟩⟩

/-- Fix the shape of two nested open tests. A single countable set meets all large
tests for which the smaller test is nonempty. -/
private theorem countable_hits [PolishSpace Z] (j : Y → K) (hj : Continuous j)
    (hc : Ccc Y) (a : K → Z → M) (ha : ∀ z, Continuous fun x ↦ a x z)
    (hlim : ∀ g, ∃ f : ℕ → Z → M, (∀ n, Continuous (f n)) ∧
      ∀ z, Tendsto (fun n ↦ f n z) atTop (𝓝 (a g z)))
    {S V : Set M} (hs : IsOpen S) (hv : IsOpen V) (hsv : closure S ⊆ V) :
    ∃ D : Set Y, D.Countable ∧ ∀ z, (∃ y, a (j y) z ∈ S) →
      ∃ y ∈ D, a (j y) z ∈ V := by
  let U (z : Z) := {y | a (j y) z ∈ S}
  have ho (z) : IsOpen (U z) := hs.preimage ((ha z).comp hj)
  let T (z : Z) := {x | a x z ∈ closure S}
  have ht (z) : IsClosed (T z) := isClosed_closure.preimage (ha z)
  let A (D : Set Y) := {z | ∀ y ∈ D, a (j y) z ∉ V}
  have hanti : Antitone A := fun _ _ h _ hm y hy ↦ hm y (h hy)
  obtain ⟨D, hD, hstab⟩ := stabilize hc U ho A hanti
  refine ⟨D, hD, ?_⟩
  rintro z ⟨y, hy⟩
  by_contra hmiss
  have hz : z ∈ A D := fun t ht hm ↦ hmiss ⟨t, ht, hm⟩
  obtain ⟨C, hC, hCA, hthin⟩ := thin hc U ho (A D)
  obtain ⟨B, hB, hzB, -⟩ := (isBasis_countableBasis Z).exists_subset_of_mem_open
    (mem_univ z) isOpen_univ
  obtain ⟨w, hw, -, x, -, hx⟩ :=
    hthin B hB _ isOpen_univ ⟨z, hz, hzB, y, mem_univ _, hy⟩
  obtain ⟨R, hR, hr⟩ := realize j U T ht (fun _ _ hm ↦ subset_closure hm) hC
  let L := A (D ∪ R)
  have hsync (b) (hb : b ∈ countableBasis Z) (W) (hW : IsOpen W) :
      hits U C b W ↔ hits U L b W := by
    constructor
    · rintro ⟨t, ht, htb, htw⟩
      exact hstab (D ∪ R) (hD.union hR) b hb W hW ⟨t, hCA ht, htb, htw⟩
    · rintro ⟨t, ht, htb, htw⟩
      exact hthin b hb W hW ⟨t, hanti (show D ⊆ D ∪ R from subset_union_left) ht, htb, htw⟩
  obtain ⟨E, hE, F, hF, hne, heq, hfin⟩ :=
    synchronize U ho C L ⟨w, hw, x, hx⟩ hsync
  obtain ⟨g, hg, hgt⟩ := hr E hE hfin
  refine baire_obstruction (a g) (hlim g) hne heq isClosed_closure hv hsv hgt ?_
  intro t htf
  have hm : j '' R ⊆ (fun x ↦ a x t) ⁻¹' Vᶜ := by
    rintro _ ⟨u, hu, rfl⟩
    exact hF htf u (Or.inr hu)
  exact closure_minimal hm (hv.isClosed_compl.preimage (ha t)) hg

end Compact

/-- Restrict to a finite tuple of coordinates in an arbitrary open neighborhood.
The tuple may be empty. -/
private theorem cylinder {P : Type} {g : P → ℝ} {W : Set (P → ℝ)}
    (hw : W ∈ 𝓝 g) :
    ∃ (n : ℕ) (z : Fin n → P) (V : Set (Fin n → ℝ)), V ∈ 𝓝 (g ∘ z) ∧
      ∀ f : P → ℝ, f ∘ z ∈ V → f ∈ W := by
  classical
  rw [nhds_pi, Filter.mem_pi'] at hw
  obtain ⟨s, t, ht, hsub⟩ := hw
  let z := fun i ↦ (s.equivFin.symm i).val
  let V := Set.univ.pi (fun i ↦ t (z i))
  refine ⟨s.card, z, V, set_pi_mem_nhds finite_univ (fun i _ ↦ ht (z i)), ?_⟩
  intro f hf
  apply hsub
  intro i hi
  have h : f (z (s.equivFin ⟨i, hi⟩)) ∈ t (z (s.equivFin ⟨i, hi⟩)) :=
    hf _ (mem_univ _)
  simpa [z] using h

/-- All possible pairs of nested basic open tests on one finite power. -/
private abbrev Shapes (n : ℕ) :=
  {p : countableBasis (Fin n → ℝ) × countableBasis (Fin n → ℝ) //
    closure p.1.val ⊆ p.2.val}

/-- Apply the two selections to all finite powers. The embedding topology
then turns the resulting countable union into a dense set. -/
private theorem separable (hK : IsRosenthalCompact K) (j : Y → K)
    (hj : IsEmbedding j) (hc : Ccc Y) : SeparableSpace Y := by
  classical
  obtain ⟨hk, -, P, _, e, hp, he, hlim⟩ := hK
  have hit (n : ℕ) (p : Shapes n) :
      ∃ D : Set Y, D.Countable ∧ ∀ z : Fin n → P, (∃ y, e (j y) ∘ z ∈ p.val.1.val) →
        ∃ y ∈ D, e (j y) ∘ z ∈ p.val.2.val := by
    refine countable_hits j hj.continuous hc (fun k z ↦ e k ∘ z) ?_ ?_
      (isOpen_of_mem_countableBasis p.val.1.property)
      (isOpen_of_mem_countableBasis p.val.2.property) p.property
    · exact fun z ↦ continuous_pi fun i ↦ (continuous_apply (z i)).comp he.continuous
    · intro g
      obtain ⟨f, hf⟩ := hlim g
      refine ⟨fun m z i ↦ f m (z i), ?_, ?_⟩
      · exact fun m ↦ continuous_pi fun i ↦ (f m).continuous.comp (continuous_apply i)
      · exact fun z ↦ tendsto_pi_nhds.2 fun i ↦ hf (z i)
  choose D hd hhit using hit
  refine ⟨⟨⋃ n, ⋃ p, D n p, countable_iUnion fun n ↦ countable_iUnion (hd n),
    dense_iff_inter_open.2 ?_⟩⟩
  rintro O ho ⟨y, hy⟩
  obtain ⟨W, hw, rfl⟩ := (he.comp hj).isInducing.isOpen_iff.1 ho
  obtain ⟨n, z, V, hv, hsub⟩ := cylinder (hw.mem_nhds (show e (j y) ∈ W from hy))
  have hb := isBasis_countableBasis (Fin n → ℝ)
  obtain ⟨B, hbB, hyB, hBV⟩ := hb.exists_closure_subset hv
  obtain ⟨A, hbA, hyA, hAB⟩ := hb.exists_closure_subset ((hb.isOpen hbB).mem_nhds hyB)
  let p : Shapes n := ⟨(⟨A, hbA⟩, ⟨B, hbB⟩), hAB⟩
  obtain ⟨x, hx, hxB⟩ := hhit n p z ⟨y, hyA⟩
  exact ⟨x, hsub (e (j x)) (hBV (subset_closure hxB)), mem_iUnion₂.2 ⟨n, p, hx⟩⟩

/-- Turn the cardinal bound into countability of each disjoint family. -/
private theorem ccc_of_cellularity (hc : topCellularity Y ≤ ℵ₀) : Ccc Y := by
  intro S hS hd
  have hb : BddAbove {κ : Cardinal | ∃ R : Set (Set Y),
      (∀ W ∈ R, IsOpen W ∧ W.Nonempty) ∧ R.PairwiseDisjoint id ∧ #R = κ} :=
    ⟨#(Set Y), by rintro _ ⟨R, -, -, rfl⟩; exact mk_set_le R⟩
  exact le_aleph0_iff_set_countable.1 ((le_csSup hb ⟨S, hS, hd, rfl⟩).trans hc)

/-- A disjoint family in a subspace yields a discrete set in the ambient space. -/
private theorem ccc_of_spread {j : Y → K} (hj : IsEmbedding j)
    (hs : topSpread K ≤ ℵ₀) : Ccc Y := by
  classical
  intro S hS hd
  choose f hf using fun U : S ↦ (hS U U.property).2
  have unique (U V : S) (h : f V ∈ U.val) : U = V := by
    by_contra hne
    exact disjoint_left.1 (hd U.property V.property (mt Subtype.ext hne)) h (hf V)
  have hdisc : IsDiscrete (range f) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.2
    rintro _ ⟨U, rfl⟩
    refine ⟨U.val, (hS U U.property).1, Subset.antisymm ?_
      (singleton_subset_iff.2 ⟨hf U, mem_range_self U⟩)⟩
    rintro _ ⟨h, V, rfl⟩
    exact mem_singleton_iff.2 (congrArg f (unique U V h).symm)
  have hb : BddAbove {κ : Cardinal | ∃ D : Set K, IsDiscrete D ∧ #D = κ} :=
    ⟨#K, by rintro _ ⟨D, -, rfl⟩; exact mk_set_le D⟩
  have hcount : (j '' range f).Countable :=
    le_aleph0_iff_set_countable.1
      ((le_csSup hb ⟨_, hdisc.image hj.isInducing, rfl⟩).trans hs)
  have : Countable (j '' range f) := hcount.to_subtype
  let g : S → (j '' range f) :=
    fun U ↦ ⟨j (f U), mem_image_of_mem j (mem_range_self U)⟩
  have hinj : Function.Injective g := by
    intro U V h
    have he : f U = f V := hj.injective (congrArg Subtype.val h)
    exact unique U V (he ▸ hf U)
  exact countable_coe_iff.1 hinj.countable

/-- A subspace of countable cellularity in a Rosenthal compactum is separable. -/
theorem separable_of_isEmbedding (hK : IsRosenthalCompact K) {j : Y → K}
    (hj : IsEmbedding j) (hc : topCellularity Y ≤ ℵ₀) : SeparableSpace Y :=
  separable hK j hj (ccc_of_cellularity hc)

/-- TBE-OP-0602. Every Rosenthal compactum of countable cellularity is separable. -/
theorem ccc_separable : PorterWoodsMonkSetTheory.CccRosenthalCompactumIsSeparable :=
  fun _ _ hK hc ↦ separable_of_isEmbedding hK IsEmbedding.id hc

/-- TBE-OP-2195. Countable spread gives countable density in every subspace. -/
theorem countable_spread_hereditary :
    PorterWoodsMonkSetTheory.CountableSpreadRosenthalCompactumIsHereditarilySeparable := by
  intro K _ hK hs
  apply ciSup_le
  intro Y
  obtain ⟨⟨D, hd, hD⟩⟩ := separable hK (Subtype.val : Y → K) IsEmbedding.subtypeVal
    (ccc_of_spread IsEmbedding.subtypeVal hs)
  exact (csInf_le' (show #D ∈ {κ : Cardinal | ∃ A : Set Y, Dense A ∧ #A = κ}
    from ⟨D, hD, rfl⟩)).trans (le_aleph0_iff_set_countable.2 hd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0602
