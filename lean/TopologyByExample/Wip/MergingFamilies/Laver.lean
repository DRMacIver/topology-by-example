/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.MergingFamilies.Branch
public import TopologyByExample.Forcing.ProperPreservation.Localize
import TopologyByExample.Forcing.CreatureQSet.Localize
import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# The forcing with trees of finite sets has the Laver property

Let `f` be a function in the generic extension whose values lie in given finite sets. For each
condition of a sequence of numbered conditions there is a function of the ground model whose initial
segments can be decided to be those of `f` in the next step of a fusion. In the step with number
`k` the values of `f` are decided below a number beyond which the width is larger than `k + 1`.
Then each value `f n` agrees with the value at `n` of the function belonging to a state for which
at most the values below `n` have been decided, and there are at most as many of these states as the
width at `n` allows.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V] {H X E : ZFSet.{u}} {p : Set (Finset ℕ)}
  {o : Finset ℕ}

/-- A function represented by a member of the model is definable. -/
theorem fn_of_width {c : ℕ → ℕ} {γ : ZFSet.{u}} (hγ : Width V c γ) : Fn V c := by
  have hm := hγ.mem
  have h1 : DefTerm V (fun ρ ↦ en.{u} (de ℕ (ρ 0))) := .en (.ofDef (.var 0))
  have h2 : DefTerm V (fun ρ ↦ en.{u} (de ℕ (ρ 1))) := .en (.ofDef (.var 1))
  have h : DefinablePred V (fun ρ ↦ ZFSet.pair (en (de ℕ (ρ 1))) (en (de ℕ (ρ 0))) ∈ γ) := by
    zfdef [h1, h2]
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ zfNat_injective (hγ.eq h), fun h ↦ ?_⟩
  have h : de ℕ (ρ 0) = c (de ℕ (ρ 1)) := h
  rw [h]
  exact hγ.val _

/-- Below each condition there is a condition which forces that the function named by a table with
values in finite sets is captured by a slalom of the ground model of a given width. -/
theorem exists_slim {hH : Merging V H} (hE : Table (poset hH) (st p) X E) (hp : Real V p)
    (hpo : IsCond H p o) {F : ZFSet.{u}} (hEF : ∀ s a, ZFSet.pair s a ∈ E → a ∈ F)
    (hF : ∀ n, (slice F n).Finite) {c : ℕ → ℕ} {γ : ZFSet.{u}} (hγ : Width V c γ) (hcg : Grows c)
    (hc1 : ∀ n, 1 ≤ c n) : ∃ q, Real V q ∧ IsCond H q o ∧ q ⊆ p ∧ ∃ S, Slim V X c S ∧
      ∀ n ∈ (ZFSet.omega : ZFSet.{u}), Hit (poset hH) E (st q) S n := by
  classical
  have hX := hE.set
  have hEV := hE.mem
  obtain ⟨e, τ, k₀, h, hC⟩ := exists_numbering_dense hH hp hpo
    (R := fun M d ↦ ∀ i, i < M → ∃ x ∈ X, Val E i x d)
    (fun hn hd ↦ all_coded (.imp (Term.lt (.ofDef (.var 0)) hn.shift) (.bex' (.const hX)
      (definable_val hEV (.ofDef (.var 1)) (.var 0) hd.shift.shift))))
    (fun _ _ _ _ h hrq hr hrt i hi ↦ (h i hi).imp fun x hx ↦ ⟨hx.1, hx.2.mono hE hr hrt hrq⟩)
    (denseBelow_vals hE hp hpo)
  obtain ⟨J, hJ, hJC, hJA⟩ := exists_branch hE h hEF hF hC
  have h0 {i : ℕ} : Term V (fun ρ ↦ de ℕ (ρ i)) := .ofDef (.var i)
  obtain ⟨v, hv, hvC⟩ := exists_choice hH (C := fun n k ↦ Agreeing X E e τ n n k (J (k, n)))
    (rel2 (R := fun (u : Finset ℕ) (z : ℕ × ℕ) ↦ u ∈ Agreeing X E e τ z.1 z.1 z.2 (J (z.2, z.1)))
      (sterm_agreeing hE h (.fst (.ofDef (.var 0))) (.fst (.ofDef (.var 0)))
        (.snd (.ofDef (.var 0))) (hJ.app (.prodMk (.snd (.ofDef (.var 0)))
          (.fst (.ofDef (.var 0)))))) (.ofDef (.var 0)) (.prodMk h0 h0)) fun n k ↦ hJC k n
  -- the length up to which values are decided in the steps
  have hcF := fn_of_width hγ
  obtain ⟨μ, hμ, hμs⟩ := exists_fn (N := V)
    (Q := fun N m ↦ N + 1 ≤ m ∧ ∀ n, m ≤ n → N + 2 ≤ c n)
    (.and (Term.le (.succ h0) h0) (all_coded (.imp (Term.le h0 h0)
      (Term.le (.succ (.succ h0)) (hcF.app h0))))) fun N ↦ by
        obtain ⟨m, hm⟩ := hcg (N + 2)
        exact ⟨m + N + 1, by omega, fun n hn ↦ hm n (by omega)⟩
  -- a state consists of the number of a condition, the length and the depth
  let kk (i : ℕ) : ℕ := i.unpair.1
  let mm (i : ℕ) : ℕ := i.unpair.2.unpair.1
  let dd (i : ℕ) : ℕ := i.unpair.2.unpair.2
  have hkk {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ kk (t ρ)) := ht.unpair.fst
  have hmm {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ mm (t ρ)) :=
    ht.unpair.snd.unpair.fst
  have hdd {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) : Term V (fun ρ ↦ dd (t ρ)) :=
    ht.unpair.snd.unpair.snd
  let φ (z : ℕ × ℕ) : ℕ := Nat.pair (Nat.pair (kk z.1.unpair.1) (μ z.1)) z.2
  have hφ : Fn V φ := by
    have h1 : Term V (fun ρ ↦ de (ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact .natPair (.natPair (hkk h1.fst.unpair.fst) (hμ.app h1.fst)) h1.snd
  have hvφ (N b : ℕ) := hvC (μ N) (kk N.unpair.1) b N.unpair.2
  obtain ⟨w, hw, hblocks, hwv, hmem⟩ := hv.exists_blocks hφ
    fun N b ↦ ⟨(hvφ N b).1.1.1, (hvφ N b).2⟩
  have hwC (N : ℕ) : w N ∈ Agreeing X E e τ (μ N) (μ N) (kk N.unpair.1)
      (J (kk N.unpair.1, μ N)) := by
    obtain ⟨b, hb, -⟩ := hwv N
    rw [hb]
    exact (hvφ N b).1
  obtain ⟨g, hg, hgs⟩ := exists_fn (N := V) (Q := fun N k' ↦ e k' ⊆ e (kk N.unpair.1) ∧
      τ k' = τ (kk N.unpair.1) ∪ w N ∧ Agree X E e (μ N) (J (kk N.unpair.1, μ N)) k') (by
    have h1 : Term V (fun ρ ↦ kk (de ℕ (ρ 0)).unpair.1) := hkk (Term.unpair h0).fst
    exact .and ((h.app h0).subset (h.app h1)) (.and ((h.def_τ.app h0).eq
      (.union (h.def_τ.app h1) (hw.app h0))) (definable_agree hE h (hμ.app h0)
        (hJ.app (.prodMk h1 (hμ.app h0))) h0))) fun N ↦ by
    obtain ⟨-, k', h1, h2, -, h3⟩ := hwC N
    exact ⟨k', h1, h2, h3⟩
  let P : Plan := {
    r := fun i ↦ e (kk i)
    τ := fun i ↦ τ (kk i)
    dep := dd
    σ := fun N ↦ Nat.pair (g N) (Nat.pair (μ N) (dd N.unpair.1 + 1))
    w := w }
  have hP : P.Good V H (Nat.pair k₀ (Nat.pair 0 0)) {i | dd i ≤ mm i} := {
      def_r := h.app (hkk h0)
      def_τ := h.def_τ.app (hkk h0)
      def_dep := hdd h0
      def_σ := .natPair (hg.app h0) (.natPair (hμ.app h0) (.succ (hdd (Term.unpair h0).fst)))
      blocks := hblocks
      real := STerm.real (T := {i | dd i ≤ mm i}) (Term.le (hdd h0) (hmm h0))
      closed := by
        refine ⟨by simp [dd, mm], fun i _ l ↦ ?_⟩
        have h1 := (hμs (Nat.pair i l)).1
        have h2 : dd i ≤ i := (Nat.unpair_right_le _).trans (Nat.unpair_right_le _)
        have h3 := Nat.left_le_pair i l
        simp only [P, dd, mm, Set.mem_ofPred_eq, Nat.unpair_pair] at h2 ⊢
        omega
      cond := fun i _ ↦ h.cond _
      below := fun i _ l ↦ by
        have := (hwC (Nat.pair i l)).1.2.1
        simpa only [Nat.unpair_pair] using this
      τ_σ := fun i _ l ↦ by
        have := (hgs (Nat.pair i l)).2.1
        simpa only [P, kk, Nat.unpair_pair] using this
      r_σ := fun i _ l ↦ by
        have := (hgs (Nat.pair i l)).1
        simpa only [P, kk, Nat.unpair_pair] using this
      dep_σ := fun i _ l ↦ by simp only [P, dd, Nat.unpair_pair]
      steps := fun i _ ↦ hmem i }
  have hq := hP.isCond hH
  have hle : P.tree V (Nat.pair k₀ (Nat.pair 0 0)) ⊆ P.r (Nat.pair k₀ (Nat.pair 0 0)) :=
    fun t ht ↦ hP.above_subset P.start_reached ⟨ht, hq.ext t ht⟩
  simp only [P, kk, Nat.unpair_pair] at hq hle
  rw [h.start] at hle
  have hk₀ : IsCond H p (τ k₀) := h.start ▸ h.cond k₀
  rw [hk₀.stem_unique hpo] at hq
  set i₀ := Nat.pair k₀ (Nat.pair 0 0) with hi₀
  have hreach {t : (ℕ → ZFSet.{u}) → ℕ} (ht : Term V t) :
      DefinablePred V (fun ρ ↦ t ρ ∈ P.reached V i₀) := Term.mem ht (.const hP.real_reached)
  have hval {n i : (ℕ → ZFSet.{u}) → ℕ} {x : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hn : Term V n)
      (hi : Term V i) (hx : DefTerm V x) :
      DefinablePred V (fun ρ ↦ Val E (n ρ) (x ρ) (e (J (kk (i ρ), n ρ + 1)))) :=
    definable_val hEV hn hx (h.app (hJ.app (.prodMk (hkk hi) hn.succ)))
  -- the values decided in a state are values of functions of earlier states
  have hguess {j : ℕ} (hj : j ∈ P.reached V i₀) : ∀ n, n < mm j → ∃ i, i ∈ P.reached V i₀ ∧
      mm i ≤ n ∧ ∃ x ∈ X, Val E n x (e (J (kk i, n + 1))) ∧ Val E n x (e (kk j)) := by
    refine hP.induction (Q := fun j ↦ ∀ n, n < mm j → ∃ i, i ∈ P.reached V i₀ ∧
      mm i ≤ n ∧ ∃ x ∈ X, Val E n x (e (J (kk i, n + 1))) ∧ Val E n x (e (kk j))) ?_ ?_ ?_ hj
    · exact all_coded (.imp (Term.lt h0 (hmm h0)) (ex_coded (.and (hreach h0) (.and
        (Term.le (hmm h0) h0) (.bex' (.const hX) (.and (hval h0 h0 (.var 0))
          (definable_val hEV h0 (.var 0) (h.app (hkk h0)))))))))
    · intro n hn
      simp [hi₀, mm] at hn
    · intro j hj _ ih l n hn
      obtain ⟨h1, h2, h3⟩ := hgs (Nat.pair j l)
      simp only [P, mm, kk, Nat.unpair_pair] at hn h1 h2 h3 ih ⊢
      rcases Nat.lt_or_ge n j.unpair.2.unpair.1 with hnj | hnj
      · obtain ⟨i, hi, him, x, hx, h4, h5⟩ := ih n hnj
        exact ⟨i, hi, him, x, hx, h4, h5.mono hE (h.real _) (h.cond _) h1⟩
      · refine ⟨j, hj, hnj, ?_⟩
        obtain ⟨x, hx, h4, h5⟩ := hJA j.unpair.1 (n + 1) (μ (Nat.pair j l)) hn n n.lt_succ_self
        exact ⟨x, hx, h4, h3.value hE hn h5⟩
  -- the slalom
  let R (n x : ZFSet.{u}) : Prop := ∃ i, i ∈ P.reached V i₀ ∧ mm i ≤ de ℕ n ∧
    Val E (de ℕ n) x (e (J (kk i, de ℕ n + 1)))
  have hR : Definable2 V R := ex_coded (.and (hreach h0) (.and (Term.le (hmm h0) h0)
    (hval h0 h0 (.var 2))))
  let S := ZFSet.pairSep R ZFSet.omega X
  have hS {n : ℕ} {x : ZFSet.{u}} : ZFSet.pair (zfNat n) x ∈ S ↔ x ∈ X ∧ R (zfNat n) x :=
    Filling.pair_mem_pairSep.trans (and_iff_right (zfNat_mem_omega n))
  have hd (n : ℕ) : de ℕ (zfNat.{u} n) = n := de_en n
  refine ⟨_, hP.real_tree, hq, hle, S, ⟨pairSep_mem hR omega_mem hX, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · let s (a : ℕ) : ℕ := Nat.casesOn a i₀ P.σ
    let T (a : ℕ) : Set ZFSet.{u} := {x | Val E n x (e (J (kk (s a), n + 1)))}
    have hT : slice S n ⊆ ⋃ a ∈ Finset.range (c n), T a := by
      intro x hx
      obtain ⟨-, i, hi, him, hv⟩ := hS.mp hx
      rw [hd] at him hv
      simp only [Set.mem_iUnion, Finset.mem_range]
      rcases hP.eq_or_step hi with rfl | ⟨j, -, l, rfl⟩
      · exact ⟨0, hc1 n, hv⟩
      · refine ⟨Nat.pair j l + 1, ?_, hv⟩
        have h1 := (hμs (Nat.pair j l)).2 n (by simpa only [P, mm, Nat.unpair_pair] using him)
        omega
    refine (Set.encard_le_encard hT).trans ((encard_biUnion_le _ T (d := 1) fun a _ ↦ ?_).trans ?_)
    · exact Set.encard_le_one_iff.mpr fun x y hx hy ↦ hE.uniq _ _ _ _ hx hy
    · simp
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hs, -, hsq⟩ := le_iff.mp hs
    obtain ⟨d, u, hd', hdu, rfl⟩ := mem_poset.mp hs
    obtain ⟨t, ht, j, hj, hjd, -, hjt⟩ := hP.exists_state hH hdu (st_subset_st.mp hsq) (n := n + 1)
      (by simp [P, hi₀, dd])
    have hjm : dd j ≤ mm j := hP.mem_of_reached hj
    have hjd : dd j = n + 1 := hjd
    obtain ⟨i, hi, him, x, hx, h1, h2⟩ := hguess hj n (by omega)
    have hr : Real V (above t d) := STerm.real (T := above t d) (.above (.const _) (.const hd'))
    exact ⟨_, st_le hr hd' (hdu.above ht) hdu above_subset, x, h2.mono hE hr (hdu.above ht) hjt,
      hS.mpr ⟨hx, i, hi, by rwa [hd], by rwa [hd]⟩⟩

/-- **The Laver property.** Functions in a generic extension by the forcing with trees of finite
sets whose values lie in finite sets of the ground model are captured by slaloms of the ground
model of all widths which tend to infinity. -/
theorem poset_localizes {M : Set ZFSet.{u}} {N : CTM.{u}} (hMN : M ⊆ N.carrier)
    {H : ZFSet.{u}} (hH : Merging N.carrier H) {G : Set ZFSet.{u}} (hG : IsGeneric (poset hH) G) :
    ProperPreservation.Localizes M N.carrier (N.extend _ hG).carrier := by
  intro c γ hγ hcg hc1 X hXM F hF hFX hFn f hf hfun hfF
  have hX := hMN hXM
  have hγN : Width N.carrier c γ := ⟨hMN hγ.mem, hγ.func, hγ.val⟩
  obtain ⟨p, hp, E, hE, hs, hEF, -⟩ :=
    CreatureQSet.exists_saturated_table hG hX hF hf hfun hfF
  have hh := hE.definable_hit
  have hsl := definable_slim hγN hX
  obtain ⟨q, hq, ⟨S, -, hS, hhit⟩, -⟩ := hG.meets_definable_denseBelow hp
    (Q := fun q ↦ ∃ S ∈ N.carrier, Slim N.carrier X c S ∧
      ∀ n ∈ ZFSet.omega, Hit (poset hH) E q S n)
    (by zfdef [hh, hsl]) (fun v hv hvp ↦ by
      obtain ⟨v, o, hvr, hvo, rfl⟩ := mem_poset.mp hv
      obtain ⟨q, hq, hqo, hqv, S, hS, h⟩ :=
        exists_slim (hE.below hvp) hvr hvo hEF hFn hγN hcg hc1
      exact ⟨_, st_mem hq hqo, st_le hq hvr hqo hvo hqv, S, hS.mem, hS, h⟩)
  refine ⟨S, hS, fun z hz ↦ ?_⟩
  obtain ⟨n, hn, x, -, rfl⟩ := ZFSet.mem_prod.mp (hfun.1 hz)
  exact hE.captured hS.mem hG hfun hs hq (hhit n hn) hz

end TopologyByExample.Forcing.MergeTree
