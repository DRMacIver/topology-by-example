/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CubeFaceSpaces
public import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.CoherentTotallyDisconnected

/-!
# The Cantor cube with limits of sequences in faces

As in `TopologyByExample.Spaces.CubeFaceSpaces` we add limit points `top n m` to the cube `C` of all
maps from `ℕ → ℕ` to the two-point space. For each `n` and `m` we choose a dense sequence of points
`mid n m i` in the face `face n m`. Changing `mid n m i` at the constant coordinates gives points
`seq n m i l` converging to `mid n m i` as `l → ∞`, and a neighbourhood of `top n m` contains almost
all members of each of these sequences.

The general facts are in the imported file. Here we show that the space is compactly generated and
that its retracts are closed, but that it is not coherent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CubeFaces

/-! ### The sequences -/

open scoped Classical in
/-- The limits of the sequences: a dense sequence in a face, marked at the constant coordinates by
the indices of the face. -/
def mid (n m i : ℕ) : Cube := fun a ↦
  if a n ≤ m then cen n a else if a = coord n (m + 1) i then !cen n a
  else if ∃ j ≥ i + m + 2, a = con j then decide ((a 0).unpair.1 = Nat.pair n m) else cen i a

theorem mid_mem_face (n m i : ℕ) : mid n m i ∈ face n m := fun _ h ↦ ite_eq_left h

theorem mid_notMem_face (n m i : ℕ) : mid n m i ∉ face n (m + 1) := fun h ↦ by
  have h1 := h (coord n (m + 1) i) (coord_same ..).le
  simp [mid, coord_same] at h1

theorem mid_con {n m i j : ℕ} (h : i + m + 2 ≤ j) :
    mid n m i (con j) = decide (j.unpair.1 = Nat.pair n m) := by
  have h1 : ¬con j n ≤ m := by simp only [con]; omega
  have h2 : con j ≠ coord n (m + 1) i := fun h' ↦ by
    have := congrFun h' n
    rw [coord_same] at this
    simp only [con] at this
    omega
  have h3 : ∃ k ≥ i + m + 2, con j = con k := ⟨j, h, rfl⟩
  simp only [mid, h1, h2, h3, ↓reduceIte]
  rfl

theorem exists_mid {W : Set Cube} (hW : IsOpen W) {n m : ℕ} (h : (W ∩ face n m).Nonempty) :
    ∃ i, mid n m i ∈ W := by
  obtain ⟨y, hy, hf⟩ := h
  obtain ⟨F, hF⟩ := exists_cyl hW hy
  obtain ⟨i, hi, hiy⟩ := exists_cen ((isClopen_cyl y F).isOpen.preimage (continuous_proj n m))
    ⟨y, by rw [mem_preimage, proj_eq_self hf]; exact mem_cyl_self y F⟩
    (F.sup (fun a ↦ a (n + 1)) + 1)
  refine ⟨i, hF fun a ha ↦ ?_⟩
  have hs := Finset.le_sup (f := fun a : ℕ → ℕ ↦ a (n + 1)) ha
  rw [← hiy a ha]
  by_cases h1 : a n ≤ m
  · simp only [mid, proj, h1, ↓reduceIte]
  · have h2 : a ≠ coord n (m + 1) i := by
      rintro rfl
      rw [coord_ne (by omega)] at hs
      omega
    have h3 : ¬∃ j ≥ i + m + 2, a = con j := by
      rintro ⟨j, hj, rfl⟩
      simp only [con] at hs
      omega
    simp only [mid, proj, h1, h2, h3, ↓reduceIte]

/-- Change a point at a constant coordinate. -/
def flip (x : Cube) (l : ℕ) : Cube := put x (con l) (!x (con l))

@[simp] theorem flip_same (x : Cube) (l : ℕ) : flip x l (con l) = !x (con l) := put_same ..

theorem flip_ne (x : Cube) {l : ℕ} {a : ℕ → ℕ} (h : a ≠ con l) : flip x l a = x a := put_ne _ h _

theorem flip_flip (x : Cube) (l : ℕ) : flip (flip x l) l = x := funext fun a ↦ by
  by_cases h : a = con l
  · subst h; simp
  · rw [flip_ne _ h, flip_ne _ h]

theorem flip_injective (x : Cube) : Function.Injective (flip x) := fun k l h ↦ by
  by_contra hne
  have h1 := congrFun h (con k)
  rw [flip_same, flip_ne _ fun h' ↦ hne (con_injective h')] at h1
  simp at h1

theorem continuous_flip (l : ℕ) : Continuous fun x ↦ flip x l := by
  refine continuous_pi fun a ↦ ?_
  by_cases h : a = con l
  · subst h
    simp only [flip_same]
    exact (continuous_of_discreteTopology (f := not)).comp (continuous_apply (con l))
  · simpa only [flip_ne _ h] using continuous_apply a

theorem eventually_con_notMem (F : Finset (ℕ → ℕ)) : ∀ᶠ l in atTop, con l ∉ F := by
  filter_upwards [eventually_gt_atTop (F.sup fun a ↦ a 0)] with l hl h
  exact (Finset.le_sup (f := fun a : ℕ → ℕ ↦ a 0) h).not_gt hl

theorem tendsto_flip (x : Cube) : Tendsto (flip x) atTop (𝓝 x) :=
  tendsto_nhds.mpr fun O hO hx ↦ by
    obtain ⟨F, hF⟩ := exists_cyl hO hx
    filter_upwards [eventually_con_notMem F] with l hl
    exact hF (put_mem_cyl (mem_cyl_self x F) hl _)

/-- The members of the sequences. -/
def seq (n m i l : ℕ) : Cube := flip (mid n m i) (m + 1 + l)

theorem seq_mem_face (n m i l : ℕ) : seq n m i l ∈ face n m :=
  put_mem_face (mid_mem_face n m i) (show m < m + 1 + l by omega) _

theorem seq_injective (n m i : ℕ) : Function.Injective (seq n m i) := fun k l h ↦ by
  have := flip_injective _ h
  omega

theorem tendsto_seq (n m i : ℕ) : Tendsto (seq n m i) atTop (𝓝 (mid n m i)) :=
  (tendsto_flip _).comp (tendsto_atTop_mono (fun l ↦ by omega : ∀ l, l ≤ m + 1 + l) tendsto_id)

/-- Sequences for different faces have no common members or limits. -/
theorem flip_mid_ne {n m k j : ℕ} (h : ¬(k = n ∧ j = m)) (i i' l l' : ℕ) :
    flip (mid n m i) l ≠ flip (mid k j i') l' ∧ mid n m i ≠ flip (mid k j i') l' := by
  let t := Nat.pair (Nat.pair n m) (i + m + i' + j + l + l' + 2)
  have ht : i + m + i' + j + l + l' + 2 ≤ t := Nat.right_le_pair _ _
  have h1 : mid n m i (con t) = true := by
    rw [mid_con (by omega)]
    simp [t]
  have h2 : flip (mid k j i') l' (con t) = false := by
    rw [flip_ne _ fun h' ↦ by have := con_injective h'; omega, mid_con (by omega)]
    simp only [t, Nat.unpair_pair, Nat.pair_eq_pair, decide_eq_false_iff_not]
    tauto
  have h3 : flip (mid n m i) l (con t) = true := by
    rw [flip_ne _ fun h' ↦ by have := con_injective h'; omega, h1]
  exact ⟨fun h' ↦ by simp [h', h2] at h3, fun h' ↦ by simp [h', h2] at h1⟩

/-- The large sets contain almost all members of the sequences in the face. -/
def eventual : Rule where
  big n m T := ∀ i, ∀ᶠ l in atTop, seq n m i l ∈ T
  thick {n m T} h := thick_iff.mpr fun W hW hne ↦ by
    obtain ⟨i, hi⟩ := exists_mid hW hne
    obtain ⟨l, hl, hl'⟩ := ((h i).and ((tendsto_seq n m i).eventually_mem (hW.mem_nhds hi))).exists
    exact ⟨_, hl', hl, seq_mem_face n m i l⟩
  mono h hs i := (h i).mono fun _ hl ↦ hs hl
  inter _ _ hS hT i := (hS i).and (hT i)
  of_subset h i := Eventually.of_forall fun l ↦ h (seq_mem_face _ _ i l)
  compl_finite h n m i := by
    have := (seq_injective n m i).tendsto_cofinite.eventually_mem h.compl_mem_cofinite
    rwa [Nat.cofinite_eq_atTop] at this
  compl_face n m i := (tendsto_seq n m i).eventually_mem
    ((isClosed_face n (m + 1)).isOpen_compl.mem_nhds (mid_notMem_face n m i))
  exists_seq {n m O} _ h := ⟨fun l ↦ seq n m l.unpair.1 l.unpair.2, fun _ ↦ seq_mem_face _ _ _ _,
    fun T _ _ hT i ↦ (h i).mono fun l hl ↦ by simpa using hT (Nat.pair i l) (by simpa using hl)⟩

/-- The cube with limit points of sequences in the faces. -/
abbrev SeqSpace : Type := Points eventual

open Points

theorem tendsto_seq_top (n m i : ℕ) :
    Tendsto (fun l ↦ (pt (seq n m i l) : SeqSpace)) atTop (𝓝 (top n m)) :=
  tendsto_nhds.mpr fun _ hU h ↦ hU.2.2 n m h i

/-! ### Compact sets -/

theorem not_coherentSpace : ¬CoherentSpace SeqSpace := fun h ↦ by
  have hs (K : Set SeqSpace) : IsSaturated K := CoherentTotallyDisconnected.isSaturated_of_t1 K
  have hK := h.isCompact_inter _ _ (tendsto_seq_top 0 0 0).isCompact_insert_range (hs _)
    (isCompact_range continuous_pt) (hs _)
  let O (l : ℕ) : Set Cube := {y | y (con (0 + 1 + l)) = !mid 0 0 0 (con (0 + 1 + l))}
  have hO {k l : ℕ} (h : seq 0 0 0 k ∈ O l) : k = l := by
    by_contra hne
    have h1 : seq 0 0 0 k (con (0 + 1 + l)) = _ := h
    rw [seq, flip_ne _ fun h' ↦ by have := con_injective h'; omega] at h1
    simp at h1
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun l ↦ (box (O l) : Set SeqSpace))
    (fun l ↦ isOpen_box (isClopen_coord _ _).isOpen) (by
      rintro z ⟨rfl | ⟨l, rfl⟩, y, hy⟩
      · cases hy
      · exact mem_iUnion.mpr ⟨l, flip_same _ _⟩)
  obtain ⟨l, hl⟩ := Infinite.exists_notMem_finset t
  obtain ⟨k, hk, hlk⟩ := mem_iUnion₂.mp (ht ⟨.inr ⟨l, rfl⟩, _, rfl⟩)
  exact hl (hO hlk ▸ hk)

instance : CompactlyGeneratedSpace SeqSpace :=
  compactlyGeneratedSpace_of_isClosed fun A hA ↦ by
    have key {f : ℕ → SeqSpace} {x : SeqSpace} (hf : Tendsto f atTop (𝓝 x)) (hx : x ∉ A) :
        ∀ᶠ l in atTop, f l ∉ A := by
      have h1 := (hA (OnePoint ℕ) _ (OnePoint.continuousMapMkNat f x hf).continuous).isOpen_compl
      have h2 := (OnePoint.continuous_iff_from_nat (id : OnePoint ℕ → OnePoint ℕ)).mp continuous_id
      exact h2.eventually_mem (h1.mem_nhds hx)
    exact isClosed_iff.mpr ⟨hA Cube pt continuous_pt, fun n hn ↦ key (tendsto_top n) hn,
      fun n m hn i ↦ key (tendsto_seq_top n m i) hn⟩

/-! ### Retracts -/

/-- A clopen set is invariant under changes of constant coordinates. -/
theorem flip_mem_of_isClopen {E : Set SeqSpace} (hE : IsClopen E) {x : Cube} {l : ℕ} (hl : 0 < l)
    (hx : pt x ∈ E) : pt (flip x l) ∈ E := by
  have hO : IsClopen (pt ⁻¹' E) := hE.preimage continuous_pt
  by_contra h
  obtain ⟨n, -, hn, hn'⟩ := exists_cen (hO.isOpen.inter
    (hO.compl.isOpen.preimage (continuous_flip l))) ⟨x, hx, h⟩ 0
  have hf : flip (cen n) l ∈ face n 0 := put_mem_face (cen_mem_face n 0) (by simpa [con]) _
  by_cases ht : top n 0 ∈ E
  · have := (eventual.thick (hE.isOpen.2.2 n 0 ht)).trans
      (closure_minimal inter_subset_left hO.isClosed)
    exact hn' (this hf)
  · have := (eventual.thick (hE.compl.isOpen.2.2 n 0 ht)).trans
      (closure_minimal inter_subset_left hO.compl.isClosed)
    exact this (cen_mem_face n 0) hn

/-- The sequences and their limits form closed sets together with the limit point. -/
theorem isClosed_insert_seq (n m i : ℕ) : IsClosed
    (cut (insert (mid n m i) (range (seq n m i))) fun k j ↦ k = n ∧ j = m : Set SeqSpace) := by
  refine isClosed_iff.mpr ⟨(tendsto_seq n m i).isCompact_insert_range.isClosed, fun k _ ↦ ?_,
    fun k j h i' ↦ Eventually.of_forall fun l ↦ ?_⟩
  · filter_upwards [eventually_gt_atTop m] with j hj h
    exact hj.ne' h.2
  · rintro (h' | ⟨l', h'⟩)
    · exact (flip_mid_ne h i i' 0 _).2 h'.symm
    · exact (flip_mid_ne h i i' _ _).1 h'

section Retract

variable {L : Set SeqSpace} {r : SeqSpace → SeqSpace} (hr : Continuous r) (hL : ∀ x, r x ∈ L)
  (hid : EqOn r id L)
include hr hL hid

theorem retract_cen {n : ℕ} (h : ∃ᶠ m in atTop, top n m ∈ L) : pt (cen n) ∈ L := by
  by_contra hn
  have hne : r (pt (cen n)) ≠ pt (cen n) := fun h ↦ hn (h ▸ hL _)
  let D : Set SeqSpace := {z | z ≠ r (pt (cen n)) ∧ (z = pt (cen n) ∨ ∃ m, z = top n m)}
  have hD : IsClosed D := by
    refine isClosed_of_finite ((finite_singleton (cen n)).subset fun y hy ↦ ?_) fun k hk ↦ ?_
    · rcases hy.2 with h | ⟨m, h⟩
      · exact pt_injective h
      · cases h
    · refine Eventually.of_forall fun m hm ↦ hk ?_
      rcases hm.2 with h | ⟨j, h⟩
      · cases h
      · obtain rfl : k = n := by injection h
        exact ⟨hne.symm, .inl rfl⟩
  have ht := ((hr.tendsto _).comp (tendsto_top n)).eventually_mem
    (hD.isOpen_compl.mem_nhds fun h ↦ h.1 rfl)
  have hu : ∀ᶠ m in atTop, (top n m : SeqSpace) ≠ r (pt (cen n)) := by
    rcases r (pt (cen n)) with y | ⟨k, j⟩
    · exact Eventually.of_forall fun m ↦ nofun
    · filter_upwards [eventually_gt_atTop j] with m hm h
      injection h
      omega
  obtain ⟨m, hm, h1, h2⟩ := (h.and_eventually (ht.and hu)).exists
  have h1 : r (top n m) ∉ D := h1
  rw [hid hm] at h1
  exact h1 ⟨h2, .inr ⟨m, rfl⟩⟩

/-- At most one change of a point at a positive constant coordinate is isolated in the trace. -/
theorem retract_flip {x : Cube} {k l : ℕ} (hk : 0 < k) (hl : 0 < l) (hlL : pt (flip x l) ∈ L)
    {T : Set Cube} (hT : IsClopen T) (hkT : T ∩ pt ⁻¹' L = {flip x k}) : l = k := by
  have hkm : flip x k ∈ T ∩ pt ⁻¹' L := hkT ▸ mem_singleton _
  let W : Set SeqSpace := box T
  have hWL : IsClosed (W ∩ L) := by
    refine isClosed_of_finite ((finite_singleton (flip x k)).subset fun y hy ↦ hkT ▸ hy)
      fun n hn ↦ ?_
    by_cases hnT : cen n ∈ T
    · have := mt (retract_cen hr hL hid) fun h ↦ hn ⟨hnT, h⟩
      exact (not_frequently.mp this).mono fun m hm h ↦ hm h.2
    · exact Eventually.of_forall fun m h ↦ hnT (h.1 (cen_mem_face n m))
  have hE : IsClopen (r ⁻¹' W) := ⟨by
    have : r ⁻¹' W = r ⁻¹' (W ∩ L) := ext fun z ↦ ⟨fun h ↦ ⟨h, hL z⟩, fun h ↦ h.1⟩
    exact this ▸ hWL.preimage hr, (isOpen_box hT.isOpen).preimage hr⟩
  have h1 : pt (flip x k) ∈ r ⁻¹' W := by
    rw [mem_preimage, hid hkm.2]
    exact hkm.1
  have h2 := flip_mem_of_isClopen hE hk h1
  rw [flip_flip] at h2
  have h3 := flip_mem_of_isClopen hE hl h2
  rw [mem_preimage, hid hlL] at h3
  have h4 : flip x l ∈ T ∩ pt ⁻¹' L := ⟨h3, hlL⟩
  rw [hkT] at h4
  exact flip_injective x h4

theorem retract_boundary {x : Cube} (hx : x ∈ closure (pt ⁻¹' L)) (hxL : pt x ∉ L)
    {V : Set SeqSpace} (hV : IsOpen V) (hVt : ∀ n m, top n m ∈ V) :
    ∃ F, ∀ y ∈ cyl x F, pt y ∈ L → pt y ∈ V := by
  have key {V : Set SeqSpace} (hV : IsOpen V) (h : r (pt x) ∈ V) :
      ∃ F, ∀ y ∈ cyl x F, pt y ∈ L → pt y ∈ V := by
    obtain ⟨F, hF⟩ := exists_cyl ((hV.preimage hr).preimage continuous_pt) h
    refine ⟨F, fun y hy hyL ↦ ?_⟩
    have : r (pt y) ∈ V := hF hy
    rwa [hid hyL] at this
  rcases h : r (pt x) with c | ⟨n, m⟩
  · have hne : x ≠ c := by
      rintro rfl
      exact hxL (h ▸ hL _)
    obtain ⟨a, ha⟩ := Function.ne_iff.mp hne
    have hO := isClopen_coord a (c a)
    obtain ⟨F, hF⟩ := key (isOpen_box hO.isOpen) (by rw [h]; rfl)
    obtain ⟨y, ⟨hyF, hy⟩, hyL⟩ := mem_closure_iff.mp hx _
      ((isClopen_cyl x F).isOpen.inter hO.compl.isOpen) ⟨mem_cyl_self x F, ha⟩
    exact absurd (hF y hyF hyL) hy
  · exact key hV (h ▸ hVt n m)

/-- Near a boundary point of the trace all points of the trace are changes of this point at a
constant coordinate. -/
theorem retract_not_flips {x : Cube} (hx : x ∈ closure (pt ⁻¹' L))
    (F : Finset (ℕ → ℕ)) : ∃ y ∈ cyl x F, pt y ∈ L ∧ ∀ l, y ≠ flip x l := by
  by_contra! h
  have hex (G : Finset (ℕ → ℕ)) : ∃ l, flip x l ∈ cyl x G ∧ 0 < l ∧ pt (flip x l) ∈ L ∧
      flip x l ∈ cyl x F := by
    classical
    obtain ⟨y, hy, hyL⟩ := mem_closure_iff.mp hx _
      (isClopen_cyl x (insert (con 0) (F ∪ G))).isOpen (mem_cyl_self _ _)
    have hyF := cyl_anti x (Finset.subset_union_left.trans (Finset.subset_insert _ _)) hy
    obtain ⟨l, rfl⟩ := h y hyF hyL
    refine ⟨l, cyl_anti x (Finset.subset_union_right.trans (Finset.subset_insert _ _)) hy,
      Nat.pos_of_ne_zero ?_, hyL, hyF⟩
    rintro rfl
    simpa using hy (con 0) (Finset.mem_insert_self _ _)
  obtain ⟨k, -, hk, hkL, hkF⟩ := hex ∅
  obtain ⟨l, hlk, hl, hlL, -⟩ := hex {con k}
  have hne : l ≠ k := by
    rintro rfl
    simpa using hlk (con l) (Finset.mem_singleton_self _)
  refine hne (retract_flip hr hL hid hk hl hlL
    ((isClopen_cyl x F).inter (isClopen_coord (con k) (!x (con k)))) (ext fun y ↦ ⟨?_, ?_⟩))
  · rintro ⟨⟨hyF, hyk⟩, hyL⟩
    obtain ⟨j, rfl⟩ := h y hyF hyL
    by_cases hj : j = k
    · rw [hj]; rfl
    · have h1 : flip x j (con k) = !x (con k) := hyk
      rw [flip_ne _ fun h' ↦ hj (con_injective h').symm] at h1
      simp at h1
  · rintro rfl
    exact ⟨⟨hkF, flip_same _ _⟩, hkL⟩

theorem isClosed_retract_trace : IsClosed (pt ⁻¹' L) := by
  classical
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hxL
  -- The points agreeing with `x` at all constant coordinates.
  let N : Set Cube := {y | ∀ l, y (con l) = x (con l)}
  have hNc : IsClosed N := by
    have : N = ⋂ l, {y : Cube | y (con l) = x (con l)} := by ext; simp [N]
    rw [this]
    exact isClosed_iInter fun l ↦ (isClopen_coord _ _).isClosed
  have hNs (n m i : ℕ) : ∀ᶠ l in atTop, seq n m i l ∉ N := by
    by_contra h
    have h : ∃ᶠ l in atTop, seq n m i l ∈ N := fun h' ↦ h h'
    obtain ⟨k, hk⟩ := h.exists
    obtain ⟨l, hl, hkl⟩ := (h.and_eventually (eventually_gt_atTop k)).exists
    have h1 := (hk (m + 1 + k)).trans (hl (m + 1 + k)).symm
    rw [seq, seq, flip_same, flip_ne _ fun h' ↦ by have := con_injective h'; omega] at h1
    simp at h1
  obtain ⟨F, hF⟩ := retract_boundary hr hL hid hx hxL
    (V := (pt '' N)ᶜ) (isClosed_image hNc hNs).isOpen_compl (by simp)
  have hFN {y : Cube} (hy : y ∈ cyl x F) (hyN : y ∈ N) : pt y ∉ L :=
    fun h ↦ hF y hy h ⟨y, hyN, rfl⟩
  -- Points of the trace near `x` that avoid more and more sequences.
  let I (M : ℕ) : Finset (ℕ → ℕ) := F ∪ (Finset.range M).image con
  have hs (M : ℕ) : ∃ y ∈ cyl x (I M), pt y ∈ L ∧
      ∀ t < M, ∀ l, y ≠ seq t.unpair.1 t.unpair.2.unpair.1 t.unpair.2.unpair.2 l := by
    -- A sequence with a limit other than `x` can be avoided near `x`.
    have hG (t : ℕ) : ∃ G : Finset (ℕ → ℕ), ∀ y ∈ cyl x G, (∀ l, y ≠ flip x l) → pt y ∈ L →
        ∀ l, y ≠ seq t.unpair.1 t.unpair.2.unpair.1 t.unpair.2.unpair.2 l := by
      generalize t.unpair.1 = n, t.unpair.2.unpair.1 = m, t.unpair.2.unpair.2 = i
      by_cases hq : mid n m i = x
      · exact ⟨∅, fun y _ hy _ l h ↦ hy (m + 1 + l) (by rw [h, seq, hq])⟩
      · obtain ⟨a, ha⟩ := Function.ne_iff.mp hq
        have hfin : {l | seq n m i l a = x a}.Finite := by
          have := (tendsto_seq n m i).eventually_mem
            ((isClopen_coord a (x a)).compl.isOpen.mem_nhds ha)
          rw [← Nat.cofinite_eq_atTop] at this
          simpa [Filter.Eventually, mem_cofinite, compl_def] using this
        have hc : IsClosed (seq n m i '' {l | seq n m i l a = x a} \ {x}) :=
          ((hfin.image _).subset sdiff_subset).isClosed
        obtain ⟨G, hG⟩ := exists_cyl hc.isOpen_compl (x := x) (by simp)
        refine ⟨insert a G, fun y hy _ hyL l h ↦ ?_⟩
        refine hG (cyl_anti x (Finset.subset_insert _ _) hy) ⟨⟨l, ?_, h.symm⟩, ?_⟩
        · change seq n m i l a = x a
          rw [← h]
          exact hy a (Finset.mem_insert_self _ _)
        · rintro rfl
          exact hxL hyL
    choose G hG using hG
    obtain ⟨y, hy, hyL, hyx⟩ := retract_not_flips hr hL hid hx
      (I M ∪ (Finset.range M).biUnion G)
    exact ⟨y, cyl_anti x Finset.subset_union_left hy, hyL, fun t ht ↦ hG t y
      (cyl_anti x ((Finset.subset_biUnion_of_mem G (Finset.mem_range.mpr ht)).trans
        Finset.subset_union_right) hy) hyx hyL⟩
  choose s hsI hsL hst using hs
  have hsl {M l : ℕ} (h : l < M) : s M (con l) = x (con l) := hsI M _
    (Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_range.mpr h)))
  -- A cluster point of these points.
  obtain ⟨e, -, he⟩ := isCompact_univ (X := Cube) (f := map s atTop) (by simp)
  have hef {O : Set Cube} (hO : IsOpen O) (h : e ∈ O) : ∃ᶠ M in atTop, s M ∈ O :=
    (mapClusterPt_iff_frequently.mp he) O (hO.mem_nhds h)
  have heF : e ∈ cyl x F := by
    by_contra h
    obtain ⟨M, hM⟩ := (hef (isClopen_cyl x F).compl.isOpen h).exists
    exact hM (cyl_anti x Finset.subset_union_left (hsI M))
  have heN : e ∈ N := fun l ↦ by
    by_contra h
    obtain ⟨M, hM, hlM⟩ := ((hef (isClopen_coord (con l) (x (con l))).compl.isOpen
      h).and_eventually (eventually_gt_atTop l)).exists
    exact hM (hsl hlM)
  have heL : e ∈ closure (pt ⁻¹' L) := mem_closure_iff.mpr fun O hO h ↦ by
    obtain ⟨M, hM⟩ := (hef hO h).exists
    exact ⟨_, hM, hsL M⟩
  let D : Set Cube := N ∪ range s
  have hD : IsClosed D := by
    refine isClosed_of_closure_subset fun y hy ↦ ?_
    by_contra hyD
    obtain ⟨l, hl⟩ : ∃ l, y (con l) ≠ x (con l) := not_forall.mp fun h ↦ hyD (.inl h)
    have hfin : (s '' Iic l).Finite := (finite_Iic l).image s
    obtain ⟨w, ⟨hw, hw'⟩, hwD⟩ := mem_closure_iff.mp hy _
      ((isClopen_coord (con l) (x (con l))).compl.isOpen.inter hfin.isClosed.isOpen_compl)
      ⟨hl, fun ⟨M, _, h⟩ ↦ hyD (.inr ⟨M, h⟩)⟩
    rcases hwD with h | ⟨M, rfl⟩
    · exact hw (h l)
    · exact hw (hsl (not_le.mp fun h ↦ hw' ⟨M, h, rfl⟩))
  have hDs (n m i : ℕ) : ∀ᶠ l in atTop, seq n m i l ∉ D := by
    let t := Nat.pair n (Nat.pair m i)
    have hf := eventual.compl_finite ((finite_Iic t).image s) n m i
    filter_upwards [hNs n m i, hf] with l h1 h2
    rintro (h | ⟨M, h⟩)
    · exact h1 h
    · refine h2 ⟨M, mem_Iic.mpr <| not_lt.mp fun hM ↦ ?_, h⟩
      exact hst M t hM l (by simpa [t] using h)
  obtain ⟨G, hG⟩ := retract_boundary hr hL hid heL (hFN heF heN)
    (V := (pt '' D)ᶜ) (isClosed_image hD hDs).isOpen_compl (by simp)
  obtain ⟨M, hM⟩ := (hef (isClopen_cyl e G).isOpen (mem_cyl_self e G)).exists
  exact hG _ hM (hsL M) ⟨_, .inr ⟨M, rfl⟩, rfl⟩

theorem retract_top {n m : ℕ} (hn : top n m ∉ L) (i : ℕ) :
    ∀ᶠ l in atTop, pt (seq n m i l) ∉ L := by
  by_contra hc
  have hf : ∃ᶠ l in atTop, pt (seq n m i l) ∈ L := fun h ↦ hc h
  have ht (i : ℕ) := (hr.tendsto _).comp (tendsto_seq_top n m i)
  rcases h : r (top n m) with c | ⟨k, j⟩
  · -- A point of the trace on the face other than `c`.
    obtain ⟨l, hlL, hlc⟩ := (hf.and_eventually
      (eventual.compl_finite (finite_singleton c) n m i)).exists
    obtain ⟨a, ha⟩ := Function.ne_iff.mp hlc
    have hO := isClopen_coord a (c a)
    obtain ⟨i', hi'⟩ := exists_mid (n := n) (m := m)
      (W := pt ⁻¹' (r ⁻¹' box {y | y a = c a}ᶜ))
      (((isOpen_box hO.compl.isOpen).preimage hr).preimage continuous_pt)
      ⟨seq n m i l, by
        change r (pt (seq n m i l)) ∈ (box _ : Set SeqSpace)
        rw [hid hlL]
        exact ha, seq_mem_face n m i l⟩
    have h1 := (ht i').eventually_mem ((isOpen_box hO.isOpen).mem_nhds (by rw [h]; rfl))
    have h2 := (((hr.comp continuous_pt).tendsto _).comp (tendsto_seq n m i')).eventually_mem
      ((isOpen_box hO.compl.isOpen).mem_nhds hi')
    obtain ⟨l', h3, h4⟩ := (h1.and h2).exists
    exact disjoint_left.mp disjoint_box h3 h4
  · have hne : ¬(k = n ∧ j = m) := by
      rintro ⟨rfl, rfl⟩
      exact hn (h ▸ hL _)
    have h1 := (ht i).eventually_mem ((isClosed_insert_seq n m i).isOpen_compl.mem_nhds
      (by rw [h]; exact hne))
    obtain ⟨l, hlL, hl⟩ := (hf.and_eventually h1).exists
    have hl : r (pt (seq n m i l)) ∉ _ := hl
    rw [hid hlL] at hl
    exact hl (.inr ⟨l, rfl⟩)

end Retract

instance : ClosedRetracts SeqSpace where
  out _ _ hr hL hid := isClosed_iff.mpr ⟨isClosed_retract_trace hr hL hid,
    fun _ hn ↦ not_frequently.mp (mt (retract_cen hr hL hid) hn),
    fun _ _ hn i ↦ retract_top hr hL hid hn i⟩

end TopologyByExample.CubeFaces
