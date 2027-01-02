/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.PacketScott.TokenOrder

/-!
# The Scott topology on the profiles

One chain approaches the target from smaller heights. A second one approaches
a label at the chosen height.

The Scott topology interface and the two approaches adapt
TopologyByExample.Spaces.HeCompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.PacketScott

variable {R : Type} [LinearOrder R] {G : Grid R}

instance : TopologicalSpace (X G) where
  IsOpen U := IsUpperSet U ∧ ∀ D : Set (X G), D.Nonempty → DirectedOn (· ≤ ·) D →
    ∀ x, IsLUB D x → x ∈ U → (D ∩ U).Nonempty
  isOpen_univ := ⟨isUpperSet_univ, fun _ hn _ _ _ _ ↦ by simpa⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨hu.1.inter hv.1, fun D hn hd x hx h ↦ ?_⟩
    obtain ⟨y, hy, hyu⟩ := hu.2 D hn hd x hx h.1
    obtain ⟨z, hz, hzv⟩ := hv.2 D hn hd x hx h.2
    obtain ⟨w, hw, hyw, hzw⟩ := hd y hy z hz
    exact ⟨w, hw, hu.1 hyw hyu, hv.1 hzw hzv⟩
  isOpen_sUnion _ h := by
    constructor
    · rintro x y hxy ⟨U, hu, hx⟩
      exact ⟨U, hu, (h _ hu).1 hxy hx⟩
    · rintro D hn hd x hx ⟨U, hu, hxU⟩
      obtain ⟨y, hy, hyU⟩ := (h _ hu).2 D hn hd x hx hxU
      exact ⟨y, hy, U, hu, hyU⟩

theorem spec_iff {x y : X G} : SpecLE x y ↔ x ≤ y := by
  have h : IsOpen {z | ¬z ≤ y} := by
    refine ⟨fun _ _ h hn hz ↦ hn (h.trans hz), fun D _ _ z hz hn ↦ ?_⟩
    by_contra hc
    exact hn (hz.2 fun w hw ↦ by_contra fun he ↦ hc ⟨w, hw, he⟩)
  rw [specLE_iff_forall_isOpen]
  exact ⟨fun he ↦ by_contra fun hn ↦ he _ h hn (le_refl y), fun he _ ho hx ↦ ho.1 he hx⟩

instance : T0Space (X G) := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro x y hne
  exact or_iff_not_imp_left.mpr fun h hy ↦
    hne (le_antisymm (spec_iff.mp (not_not.mp h)) (spec_iff.mp hy))

private theorem lub {D : Set (X G)} {x : X G} : IsSpecLUB D x ↔ IsLUB D x := by
  unfold IsSpecLUB IsLUB IsLeast
  simp only [spec_iff, upperBounds, lowerBounds, mem_ofPred_eq]

private theorem dir {D : Set (X G)} : DirectedOn SpecLE D ↔ DirectedOn (· ≤ ·) D := by
  simp only [DirectedOn, spec_iff]

instance : DSpace (X G) where
  t0 := inferInstance
  exists_lub_and_mem_closure D hn hd := by
    obtain ⟨x, hx⟩ := complete hn (dir.mp hd)
    refine ⟨x, lub.mpr hx.lub, mem_closure_iff.mpr fun U ho hu ↦ ?_⟩
    exact (ho.2 D hn (dir.mp hd) x hx.lub hu).mono (inter_comm _ _).subset

instance : ScottTopologySpace (X G) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro ho
      exact ⟨IsOpen.isSaturated ho, fun D hn hd x hx ↦ ho.2 D hn (dir.mp hd) x (lub.mp hx)⟩
    intro h
    exact ⟨fun x y hxy hx ↦ isSaturated_iff_forall_specLE.mp h.1 x hx y (spec_iff.mpr hxy),
      fun D hn hd x hx ↦ h.2 D hn (dir.mpr hd) x (lub.mpr hx)⟩

theorem open_height (s : ℚ) : IsOpen {x : X G | s < x.ht} := by
  refine ⟨fun _ _ h ht ↦ lt_of_lt_of_le ht (X.hmono h), fun D hn hd x hs hx ↦ ?_⟩
  obtain ⟨y, hy⟩ := complete hn hd
  obtain rfl := hs.unique hy.lub
  exact hy.2 s hx

theorem open_miss (z : Token R) : IsOpen {x : X G | z ∉ x.E} := by
  refine ⟨fun _ _ h hm hz ↦ hm (h hz), fun D hn hd x hs hx ↦ ?_⟩
  obtain ⟨y, hy⟩ := complete hn hd
  obtain rfl := hs.unique hy.lub
  by_contra hc
  exact hx ((hy.1 z).mpr fun w hw ↦ by_contra fun he ↦ hc ⟨w, hw, he⟩)

/-- A strict height cut and finitely many forbidden coordinates. -/
def W (G : Grid R) (s : ℚ) (F : Finset (Token R)) : Set (X G) :=
  {x | s < x.ht ∧ ∀ z ∈ F, z ∉ x.E}

theorem open_W (G : Grid R) (s : ℚ) (F : Finset (Token R)) : IsOpen (W G s F) := by
  rw [show W G s F = {x : X G | s < x.ht} ∩ ⋂ z ∈ F, {x | z ∉ x.E} by ext; simp [W]]
  exact (open_height _).inter (isOpen_biInter_finset fun z _ ↦ open_miss z)

variable {U : Set (X G)}

theorem Block.hit (B : Block G) (hv : Valid G B.ht B.rk B.last) (ho : IsOpen U)
    (hx : (⟨B.ht, B.rk, B.last, hv⟩ : X G) ∈ U) : ∃ n, B.link hv n ∈ U := by
  have hd : DirectedOn (· ≤ ·) (range (B.link hv)) := by
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩
    exact ⟨_, mem_range_self (max m n), B.link_mono hv (le_max_left _ _),
      B.link_mono hv (le_max_right _ _)⟩
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := ho.2 _ (range_nonempty _) hd _ (B.exact hv).lub hx
  exact ⟨n, hn⟩

private theorem lower_level (ho : IsOpen U) {x : X G} (hx : x ∈ U) :
    ∃ s < x.ht, ∀ (a : R) (E : Board R) (hs : Strict G s E) (hb : Below E a),
      E ⊆ x.E → label hs hb ∈ U := by
  by_contra! hn
  obtain ⟨t, hm, ht, hl⟩ := exists_seq_strictMono_tendsto x.ht
  choose a E hs hb he hbad using fun n ↦ hn (t n) (ht n)
  obtain ⟨b, ha⟩ := G.later (fun n ↦ max x.rk (a n))
  let u (n : ℕ) := stamp (t n, 0) (a n)
  let A (n : ℕ) := x.E ∪ {z | ∃ j ≥ n, z ∈ u j}
  have hA (n : ℕ) : Wide G (t n) (A n) := by
    intro c
    by_cases h : ∃ i ≥ n, c = (t i, 0)
    · obtain ⟨i, hi, rfl⟩ := h
      have eq : row (A n) (t i, 0) = packet (a i) := by
        ext d
        refine ⟨?_, fun hd ↦ Or.inr ⟨i, hi, rfl, hd⟩⟩
        rintro (hz | ⟨j, _, e, hj⟩)
        · exact ((ht i).not_ge (x.bounds.2.2.1 _ hz)).elim
        have hji : i = j := hm.injective (congrArg Prod.fst e)
        subst j
        exact hj
      rw [eq]
      exact G.one _ _ _
    have eq : row (A n) c = row x.E c := by
      ext d
      refine ⟨?_, fun h ↦ Or.inl h⟩
      rintro (h' | ⟨m, hme, e, _⟩)
      · exact h'
      exact (h ⟨m, hme, e⟩).elim
    rw [eq]
    exact (x.strict (ht n)).wide c
  let B : Block G :=
    { a := b
      t := t
      A := A
      last := x.E
      ht := x.ht
      rk := x.rk
      bd := by
        intro n c r h
        by_cases hc : ∃ j ≥ n, c = (t j, 0) ∧ r = a j
        · obtain ⟨j, _, _, rfl⟩ := hc
          exact (le_max_right _ _).trans_lt (ha j)
        have hf : Full x.E c r := fun k ↦ Or.resolve_right (h k) hc
        exact (x.bounds.2.2.2 _ _ hf).trans_lt ((le_max_left _ _).trans_lt (ha n))
      high := by
        rintro n z (h | ⟨j, hj, e, _⟩)
        · exact (ht n).le.trans (x.bounds.2.2.1 z h)
        exact (hm.monotone hj).trans_eq (congrArg Prod.fst e.symm)
      attains := fun n ↦
        ⟨((t n, 0), a n, (0, 0)), Or.inr ⟨n, le_rfl, rfl, rfl⟩, rfl⟩
      room := by
        rintro n m _ z (h | ⟨i, _, e, _⟩) hz
        · exact ((ht m).not_ge ((x.bounds.2.2.1 z h).trans_eq hz)).elim
        exact congrArg Prod.snd e
      ok := hA
      tm := hm.monotone
      am := by
        rintro n m h z (hz | ⟨j, hj, h'⟩)
        · exact Or.inl hz
        exact Or.inr ⟨j, h.trans hj, h'⟩
      meet := by
        intro z
        refine ⟨fun h ↦ ?_, fun hz _ ↦ Or.inl hz⟩
        rcases h 0 with hz | ⟨i, _, ei, _⟩
        · exact hz
        rcases h (i+1) with hz | ⟨j, hj, ej, _⟩
        · exact hz
        have heq : j = i := hm.injective (congrArg Prod.fst (ej.symm.trans ei))
        exact (Nat.not_succ_le_self i (heq ▸ hj)).elim
      tends := fun s h ↦ ((tendsto_order.mp hl).1 s h).exists }
  obtain ⟨n, h⟩ := B.hit x.ok ho hx
  apply hbad n
  refine ho.1 ?_ h
  rintro z (hz | hz)
  · exact Or.inl (Or.inr ⟨n, le_rfl, hz⟩)
  exact Or.inl (Or.inl (he n hz))

private theorem label_hit {s : ℚ} {ι : Type} (f : Ultrafilter ι) (y : ι → X G)
    (hy : ∀ i, s < (y i).ht) (a : R) (hb : Below (limSet f (X.E ∘ y)) a)
    (ho : IsOpen U) (hx : label (strict_lim f _ (fun i ↦ (y i).strict (hy i))) hb ∈ U) :
    ∃ i, y i ∈ U := by
  let p := X.E ∘ y
  have hs (i) : Strict G s (p i) := (y i).strict (hy i)
  obtain ⟨r, A, _, ha, hw, hm, hsub, hend⟩ := G.select f p (fun i ↦ (hs i).1)
    (fun i ↦ (hs i).2) (fun _ _ ↦ True) (fun _ ↦ Eventually.of_forall fun _ ↦ trivial)
  obtain ⟨c, hc⟩ := Wide.bound (G := G) (s := s) (E := A 0) (hw 0)
  obtain ⟨b, h⟩ := G.later (fun _ ↦ max a c)
  let B : Block G :=
    { a := b
      t := fun _ ↦ s
      A := fun n ↦ labeled s a (A n)
      last := labeled s a (limSet f p)
      ht := s
      rk := a
      bd := by
        intro n d b' hfull
        rcases full_labeled hfull with ⟨_, rfl⟩ | hz
        · exact (le_max_left _ _).trans_lt (h 0)
        exact (hc d b' (hz.mono (hm (Nat.zero_le n)))).trans ((le_max_right _ _).trans_lt (h 0))
      high := by
        rintro n z (⟨e, _⟩ | hz)
        · exact (congrArg Prod.fst e.symm).le
        exact (ha n z hz).le
      attains := fun _ ↦ ⟨((s, 0), a, (0, 0)), Or.inl ⟨rfl, rfl⟩, rfl⟩
      room := by
        rintro n m _ z (⟨e, _⟩ | h) hz
        · exact congrArg Prod.snd e
        exact ((ha n z h).ne hz.symm).elim

      ok := fun n ↦ wide_labeled a (ha n) (hw n)
      tm := monotone_const
      am := fun _ _ h ↦ union_subset_union Subset.rfl (hm h)
      meet := by
        intro z
        refine ⟨fun hz ↦ ?_, ?_⟩
        · by_cases e : z ∈ stamp (s, 0) a
          · exact Or.inl e
          exact Or.inr ((hend z).mp fun n ↦ Or.resolve_left (hz n) e)
        rintro (e | e) n
        · exact Or.inl e
        exact Or.inr ((hend z).mpr e n)
      tends := fun _ hs ↦ ⟨0, hs⟩ }
  let hv := Valid.label (strict_lim f p hs) hb
  obtain ⟨n, hn⟩ := B.hit hv ho hx
  exact ⟨r n, ho.1 (show B.link hv n ≤ y (r n) from fun _ hz ↦
    Or.inl (Or.inr (hsub n hz))) hn⟩

theorem basis (ho : IsOpen U) {x : X G} (hx : x ∈ U) :
    ∃ s F, x ∈ W G s F ∧ W G s F ⊆ U := by
  classical
  obtain ⟨s, hs, hsub⟩ := lower_level ho hx
  by_contra! hn
  let I := {z | z ∉ x.E}
  have hex (F : Finset I) : ∃ y : X G, s < y.ht ∧ y ∉ U ∧ ∀ z ∈ F, z.val ∉ y.E := by
    have hw : x ∈ W G s (F.image Subtype.val) := by
      refine ⟨hs, fun z hz ↦ ?_⟩
      obtain ⟨w, _, rfl⟩ := Finset.mem_image.mp hz
      exact w.property
    obtain ⟨y, ⟨hy, ha⟩, hout⟩ := not_subset.mp (hn s _ hw)
    exact ⟨y, hy, hout, fun z h ↦ ha _ (Finset.mem_image_of_mem _ h)⟩
  choose y hy hout havoid using hex
  let f := Ultrafilter.of (atTop : Filter (Finset I))
  let p := X.E ∘ y
  have he : limSet f p ⊆ x.E := by
    intro z hz
    by_contra h
    let w : I := ⟨z, h⟩
    obtain ⟨F, hF, hF'⟩ := ((show ∀ᶠ F in (f : Filter (Finset I)), z ∈ (y F).E from hz).and
      ((eventually_ge_atTop ({w} : Finset I)).filter_mono (Ultrafilter.of_le _))).exists
    exact havoid F w (hF' (Finset.mem_singleton_self _)) hF
  have hr := strict_lim (G := G) (s := s) f p fun i ↦ (y i).strict (hy i)
  obtain ⟨a, hb⟩ := hr.wide.bound
  obtain ⟨i, hi⟩ := label_hit f y hy a hb ho (hsub _ _ hr hb he)
  exact hout i hi

end TopologyByExample.PacketScott
