/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LadderSpace

/-!
# The space on the tree of finite sequences of countable limit ordinals is Tychonoff

Between two consecutive basic neighbourhoods of an infinite sequence there is a clopen set.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LadderSpace

open TreeTools Vert Pt

private theorem countable_Iic (j : Ord1) : (Iic j).Countable := by
  rw [← insert_Iio]
  exact (to_countable (Iio j)).insert j

private theorem length_ne {s : List Lim} {j : Lim} : ¬ (j :: s) <:+ s := fun h => by
  have := h.length_le
  rw [List.length_cons] at this
  omega

private theorem cons_inj {s t : List Lim} {i j : Lim} (h : (i :: s) <:+ (j :: t))
    (hl : s.length = t.length) : i = j := by
  have := h.eq_of_length (by rw [List.length_cons, List.length_cons, hl])
  exact (List.cons.inj this).1

theorem exists_clopen_between (s : List Lim) (j : Lim) :
    ∃ C : Set Pt, IsClopen C ∧ V (j :: s) ⊆ C ∧ C ⊆ V s := by
  classical
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.1 (countable_Iic j.val)
  have hfin : ∀ n, {ξ | ξ ≤ j.val ∧ g ξ ≤ n}.Finite := fun n =>
    Finite.of_finite_image ((finite_Iic n).subset (image_subset_iff.2 fun ξ h => h.2))
      (hg.mono fun ξ h => h.1)
  have hζ : ∀ (i : Lim) (d : Data), ∃ ζ, ∀ ξ ≤ j.val, g ξ ≤ g i.val → d.u ξ < ζ := fun i d => by
    obtain ⟨b, hb⟩ := ((hfin (g i.val)).image d.u).bddAbove
    exact ⟨b + 1, fun ξ h h' => Nat.lt_succ_of_le (hb ⟨ξ, ⟨h, h'⟩, rfl⟩)⟩
  choose ζ hζ using hζ
  let C : Set Pt := (⋃ i ∈ {i : Lim | i ≤ j}, V (i :: s)) ∪
    ((⋃ i ∈ {i : Lim | i ≤ j}, ⋃ d, N (ζ i d) (pt (i :: s) d)) ∪
      ⋃ γ ∈ Iio j.val, ⋃ m, N 0 (yp s γ m))
  -- the edges in `C`
  have hed : ∀ p q, ed p q ∈ C → Adj p q → (∃ i ≤ j, Ext (i :: s) p) ∨
      (∃ d d' i, i ≤ j ∧ p = pt s d ∧ q = pt (i :: s) d' ∧ d.x < i.val ∧ ζ i d' ≤ d'.u d.x) ∨
      ∃ γ m, γ < j.val ∧ p = yp s γ m := by
    rintro p q (h | h | h) ha
    · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      exact Or.inl ⟨i, hi, h⟩
    · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
      obtain ⟨d', h⟩ := mem_iUnion.1 h
      rcases h with ⟨-, ⟨rfl, -⟩ | ⟨rfl, h⟩⟩
      · exact Or.inl ⟨i, hi, List.suffix_rfl⟩
      · rcases p with ⟨t, d⟩ | ⟨t, γ, m⟩ | l
        · obtain ⟨rfl, hx⟩ := ha
          exact Or.inr (Or.inl ⟨d, d', i, hi, rfl, rfl, hx, h⟩)
        · obtain ⟨rfl, n, rfl⟩ := ha
          exact Or.inr (Or.inr ⟨_, m, ((lad i).below n).trans_le hi, rfl⟩)
        · exact ha.elim
    · obtain ⟨γ, hγ, h⟩ := mem_iUnion₂.1 h
      obtain ⟨m, h⟩ := mem_iUnion.1 h
      rcases h with ⟨-, ⟨rfl, -⟩ | ⟨rfl, -⟩⟩
      · exact Or.inr (Or.inr ⟨γ, m, hγ, rfl⟩)
      · rcases p with _ | _ | _ <;> exact ha.elim
  have hExt : ∀ p i, i ≤ j → Ext (i :: s) p → ve p ∈ C := fun p i hi h => by
    by_cases hb : Bey (i :: s) p
    · exact Or.inl (mem_iUnion₂.2 ⟨i, hi, hb⟩)
    · rcases p with ⟨t, d⟩ | ⟨t, γ, m⟩ | l
      · have h1 : t = i :: s := by
          by_contra hne
          exact hb ⟨h, hne⟩
        subst h1
        exact Or.inr (Or.inl (mem_iUnion₂.2 ⟨i, hi, mem_iUnion.2 ⟨d, rfl⟩⟩))
      · exact absurd h hb
      · exact h.elim
  have hyp : ∀ γ m, γ < j.val → ve (yp s γ m) ∈ C := fun γ m h =>
    Or.inr (Or.inr (mem_iUnion₂.2 ⟨γ, h, mem_iUnion.2 ⟨m, rfl⟩⟩))
  have hVs : C ⊆ V s := by
    refine union_subset (iUnion₂_subset fun i _ => V_anti (List.suffix_cons _ _)) (union_subset
      (iUnion₂_subset fun i _ => iUnion_subset fun d => ?_)
      (iUnion₂_subset fun γ _ => iUnion_subset fun m => N_subset_V List.suffix_rfl))
    exact (N_anti (Nat.zero_le _) _).trans
      (N_subset_V ⟨List.suffix_cons _ _, List.cons_ne_self _ _⟩)
  refine ⟨C, ⟨⟨isOpen_iff.2 ⟨fun p hp => ?_, fun e he => ?_⟩⟩, ?_⟩,
    fun z hz => Or.inl (mem_iUnion₂.2 ⟨j, le_refl j, hz⟩), hVs⟩
  · -- it is enough to consider the edges
    suffices h : ∃ k, ∀ q r, Adj q r → ed q r ∈ N k p → ed q r ∉ C by
      obtain ⟨k, hk⟩ := h
      refine ⟨k, ?_⟩
      rintro (q | ⟨q, r⟩ | e) hz
      · rw [show q = p from hz]
        exact hp
      · exact hk q r hz.1 hz
      · exact hz.elim
    -- edges which begin in `p`
    have hout : (∀ d, p ≠ pt s d) → ∀ r, Adj p r → ed p r ∉ C := fun hps r ha hr => by
      rcases hed p r hr ha with ⟨i, hi, h⟩ | ⟨d, d', i, -, h, -⟩ | ⟨γ, m, hγ, rfl⟩
      · exact hp (hExt p i hi h)
      · exact hps d h
      · exact hp (hyp γ m hγ)
    -- edges which end in `p`
    have hin : (∀ i d, p ≠ pt (i :: s) d) → ∀ q, Adj q p → ed q p ∉ C := fun hps q ha hr => by
      rcases hed q p hr ha with ⟨i, hi, h⟩ | ⟨d, d', i, -, -, h, -⟩ | ⟨γ, m, hγ, rfl⟩
      · exact hp (hExt p i hi (ha.bey h).ext)
      · exact hps i d' h
      · rcases p with ⟨_ | ⟨i, t⟩, d⟩ | _ | _ <;> try exact ha.elim
        exact hps i d (by rw [ha.1])
    by_cases h1 : ∃ d, p = pt s d
    · obtain ⟨d, rfl⟩ := h1
      have h2 : {i : Lim | i ≤ j ∧ g i.val ≤ g d.x}.Finite :=
        ((hfin (g d.x)).preimage Subtype.val_injective.injOn).subset fun i hi => ⟨hi.1, hi.2⟩
      obtain ⟨b, hb⟩ := (h2.image d.m).bddAbove
      refine ⟨b + 1, fun q r ha hz hC => ?_⟩
      obtain ⟨-, ⟨rfl, hk⟩ | ⟨rfl, hk⟩⟩ := hz
      · rcases hed _ r hC ha with ⟨i, hi, h⟩ | ⟨d₁, d', i, hi, h, rfl, hx, h3⟩ | ⟨γ, m, hγ, h⟩
        · exact length_ne h
        · obtain ⟨-, rfl⟩ := Vert.pt.inj h
          have hk : b + 1 ≤ d.m i := hk
          have h4 : ¬ g i.val ≤ g d.x := fun h => by
            have := hb ⟨i, ⟨hi, h⟩, rfl⟩
            omega
          have h5 := hζ i d' d.x (hx.le.trans hi) (not_le.1 h4).le
          omega
        · cases h
      · refine hin (fun i d' h => ?_) q ha hC
        exact absurd (Vert.pt.inj h).1.symm (List.cons_ne_self _ _)
    · push Not at h1
      by_cases h2 : ∃ i d, p = pt (i :: s) d
      · obtain ⟨i, d, rfl⟩ := h2
        have hij : ¬ i ≤ j := fun h => hp (hExt _ i h List.suffix_rfl)
        obtain ⟨b, hb⟩ := ((finite_ladder (not_le.1 hij)).image d.v).bddAbove
        refine ⟨b + 1, fun q r ha hz hC => ?_⟩
        obtain ⟨-, ⟨rfl, hk⟩ | ⟨rfl, hk⟩⟩ := hz
        · exact hout h1 r ha hC
        · rcases hed q _ hC ha with ⟨i', hi, h⟩ | ⟨d₁, d', i', hi, h, h3, -⟩ | ⟨γ, m, hγ, rfl⟩
          · exact hp (hExt _ i' hi (ha.bey h).ext)
          · exact hij ((List.cons.inj (Vert.pt.inj h3).1).1 ▸ hi)
          · have hk : b + 1 ≤ d.v γ := hk
            have := hb ⟨γ, ⟨ha.2, hγ.le⟩, rfl⟩
            omega
      · push Not at h2
        refine ⟨0, fun q r ha hz hC => ?_⟩
        obtain ⟨-, ⟨rfl, hk⟩ | ⟨rfl, hk⟩⟩ := hz
        · exact hout h1 r ha hC
        · exact hin h2 q ha hC
  · -- the infinite sequences
    have key : ∀ i ≤ j, (V (i :: s) ∩ V (PiNat.res e (s.length + 1))).Nonempty → False := by
      intro i hi h
      have h1 := V_inter_V h (by simp)
      refine he (Or.inl (mem_iUnion₂.2 ⟨i, hi, ?_⟩))
      rw [h1.eq_of_length (by simp)]
      exact en_mem_V_res e _
    have hs : ∀ {p}, Ext (PiNat.res e (s.length + 1)) p → (∀ d, p ≠ pt s d) ∧
        ∀ γ m, p ≠ yp s γ m := fun {p} h => by
      constructor
      · rintro d rfl
        have := (show PiNat.res e (s.length + 1) <:+ s from h).length_le
        rw [PiNat.res_length] at this
        omega
      · rintro γ m rfl
        have := (show PiNat.res e (s.length + 1) <:+ s from h).length_le
        rw [PiNat.res_length] at this
        omega
    refine ⟨s.length + 1, fun z hz hC => ?_⟩
    rcases z with p | ⟨p, q⟩ | e'
    · rcases hC with h | h | h
      · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
        exact key i hi ⟨_, h, hz⟩
      · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
        obtain ⟨d, h⟩ := mem_iUnion.1 h
        obtain rfl : p = pt (i :: s) d := h
        have h1 : PiNat.res e (s.length + 1) <:+ i :: s := hz.1
        exact hz.2 (h1.eq_of_length (by simp)).symm
      · obtain ⟨γ, hγ, h⟩ := mem_iUnion₂.1 h
        obtain ⟨m, h⟩ := mem_iUnion.1 h
        exact (hs (Bey.ext hz)).2 γ m h
    · by_cases ha : Adj p q
      · rcases hed p q hC ha with ⟨i, hi, h⟩ | ⟨d, d', i, -, h, -⟩ | ⟨γ, m, hγ, h⟩
        · exact key i hi ⟨ed p q, h, hz⟩
        · exact (hs hz).1 d h
        · exact (hs hz).2 γ m h
      · rcases hC with h | h | h
        · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
          exact key i hi ⟨_, h, hz⟩
        · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
          obtain ⟨d, h⟩ := mem_iUnion.1 h
          exact ha h.1
        · obtain ⟨γ, hγ, h⟩ := mem_iUnion₂.1 h
          obtain ⟨m, h⟩ := mem_iUnion.1 h
          exact ha h.1
    · rcases hC with h | h | h
      · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
        exact key i hi ⟨_, h, hz⟩
      · obtain ⟨i, hi, h⟩ := mem_iUnion₂.1 h
        obtain ⟨d, h⟩ := mem_iUnion.1 h
        exact h
      · obtain ⟨γ, hγ, h⟩ := mem_iUnion₂.1 h
        obtain ⟨m, h⟩ := mem_iUnion.1 h
        exact h
  · exact (isOpen_biUnion fun i _ => isOpen_V _).union
      ((isOpen_biUnion fun i _ => isOpen_iUnion fun d => isOpen_N _ _).union
        (isOpen_biUnion fun γ _ => isOpen_iUnion fun m => isOpen_N _ _))

instance : T35Space Pt := t35Space_of_clopen fun x U hU hx => by
  rcases x with p | ⟨p, q⟩ | e
  · obtain ⟨k, hk⟩ := (isOpen_iff.1 hU).1 p hx
    exact ⟨_, isClopen_N k p, mem_N_self _ _, hk⟩
  · exact ⟨_, ⟨isClosed_singleton, isOpen_ed _ _⟩, rfl, singleton_subset_iff.2 hx⟩
  · obtain ⟨m, hm⟩ := (isOpen_iff.1 hU).2 e hx
    obtain ⟨C, hC, h1, h2⟩ := exists_clopen_between (PiNat.res e m) (e m)
    exact ⟨C, hC, h1 (en_mem_V_res e (m + 1)), h2.trans hm⟩

end TopologyByExample.OpenProblems.Resolved.LadderSpace
