/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Graft
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Replacing the cones above a splitting node

Above all but finitely many successors of a splitting node, a Miller tree can be replaced by smaller
trees. The result is a Miller tree below the old one, also for a given order `≤ₙ` if the cutoff is
large enough.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Replacing a tail of the cones at a Miller split

Leave all nodes outside the indicated cones unchanged. Above the threshold,
retain only the supplied family of cone refinements. -/

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

/-- The original tree and an internal family of refinements on an
unbounded set of immediate successors. -/
structure Data (M : Set ZFSet.{u}) [TransitiveModel M] (T s J F : ZFSet.{u}) : Prop where
  tree : IsMillerTree M T
  base : s ∈ T
  indices : J ∈ M
  unbounded : IsInfiniteSubOmega J
  child : ∀ i ∈ J, snoc s i ∈ T
  family : F ∈ M
  functional : IsFunction F
  domain : dom F = J
  le : ∀ i ∈ J, (millerPoset M).Le (apply F i) (subtreeAt T (snoc s i))

/-- The node is outside every cone changed by the pruning. -/
def Outside (s m u : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, m ∈ i → ¬ snoc s i ⊆ u

/-- Change the cones at s strictly above m according to J and F. -/
def prune (T s m J F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∀ i ∈ ZFSet.omega, m ∈ i → snoc s i ⊆ u →
    i ∈ J ∧ ∃ V ∈ ran F, ZFSet.pair i V ∈ F ∧ u ∈ V) T

private theorem definable_child_prefix (hs : s ∈ M) :
    Definable2 M (fun i u ↦ snoc s i ⊆ u) := by
  refine (DefinablePred.ex (((PureDelta0.isSnoc 0 2 1).toDefinablePred.spec hs).and
    (PureDelta0.subset 0 2).toDefinablePred)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
    fun h ↦ ⟨_, insert_mem (pair_mem (dom_mem hs) (hρ 0)) hs, rfl, h⟩⟩

namespace Data

variable (h : Data M T s J F)
include h

theorem internal (hm : m ∈ ZFSet.omega) : prune T s m J F ∈ M := by
  refine sep_mem_of_definable ?_ h.tree.1
  exact DefinablePred.ball_const trans omega_mem
    ((DefinablePred.const_mem (trans omega_mem hm) 0).imp
      ((definable_child_prefix (trans h.tree.1 h.base)).imp
        ((DefinablePred.mem_const h.indices 0).and
          (DefinablePred.bex_const trans (ran_mem h.family)
            ((Delta0Pred.pair_mem_const trans nonempty h.family 1 0).toDefinable.and
              (DefinablePred.mem nonempty 2 0))))))

theorem mem_iff : u ∈ prune T s m J F ↔ u ∈ T ∧
    ∀ i ∈ ZFSet.omega, m ∈ i → snoc s i ⊆ u → i ∈ J ∧ u ∈ apply F i := by
  rw [prune, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨fun hp i hi hmi hsu ↦ ?_, fun hp i hi hmi hsu ↦ ?_⟩
  · obtain ⟨hij, V, -, hv, hu⟩ := hp i hi hmi hsu
    exact ⟨hij, (apply_eq_of_mem h.functional hv).symm ▸ hu⟩
  obtain ⟨hij, hu⟩ := hp i hi hmi hsu
  have hpair := pair_apply_mem h.functional (h.domain.symm ▸ hij)
  exact ⟨hij, _, mem_ran.mpr ⟨i, hpair⟩, hpair, hu⟩

theorem piece (hi : i ∈ J) : IsMillerTree M (apply F i) :=
  (millerPoset_le_iff.mp (h.le _ hi)).1

theorem piece_subset (hi : i ∈ J) : apply F i ⊆ subtreeAt T (snoc s i) :=
  (millerPoset_le_iff.mp (h.le _ hi)).2.2

theorem child_in_piece (hi : i ∈ J) : snoc s i ∈ apply F i := by
  obtain ⟨u, hu, -, hsp⟩ := (h.piece hi).exists_split (h.piece hi).2.2.1
  have hv := h.child _ hi
  have hsub := h.piece_subset hi
  have hu' : snoc s i ∈ subtreeAt T (snoc s i) :=
    ZFSet.mem_sep.mpr ⟨hv, .inl fun _ hx ↦ hx⟩
  have hs := (hsp.mono hsub).above_trunk (h.tree.subtree hv).2.1 (hsub hu) hu'
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact (h.piece hi).prefix_mem hu (h.tree.2.1 hv) hs

/-- Every chosen piece survives, including those on the side of the
cutoff where no restriction is imposed. -/
theorem piece_survives (hi : i ∈ J) : apply F i ⊆ prune T s m J F := by
  intro u hu
  obtain ⟨ht, hcom⟩ := ZFSet.mem_sep.mp (h.piece_subset hi hu)
  refine h.mem_iff.mpr ⟨ht, fun j _ _ hj ↦ ?_⟩
  have he : j = i := by
    rcases hcom with hsub | hsub
    · exact snoc_index_eq_of_subset (h.tree.2.1 (h.child _ hi)) (fun _ hx ↦ hsub (hj hx))
        (fun _ hx ↦ hx)
    exact snoc_index_eq_of_subset (h.tree.2.1 ht) hj hsub
  exact he.symm ▸ ⟨hi, hu⟩

theorem cone_subset (hi : i ∈ ZFSet.omega) (hmi : m ∈ i)
    (hchild : snoc s i ∈ prune T s m J F) :
    i ∈ J ∧ subtreeAt (prune T s m J F) (snoc s i) ⊆ apply F i := by
  obtain ⟨hij, hc⟩ := (h.mem_iff.mp hchild).2 i hi hmi (fun _ hx ↦ hx)
  refine ⟨hij, fun u hu ↦ ?_⟩
  obtain ⟨hu, hus | hsu⟩ := ZFSet.mem_sep.mp hu
  · exact (h.piece hij).prefix_mem hc (h.tree.2.1 (ZFSet.mem_sep.mp hu).1) hus
  exact ((h.mem_iff.mp hu).2 i hi hmi hsu).2

theorem split : MillerSplit (prune T s m J F) s := by
  intro k hk
  obtain ⟨i, hi, hki⟩ := h.unbounded.2 _ hk
  exact ⟨i, h.unbounded.1 hi, hki, h.piece_survives hi (h.child_in_piece hi)⟩

end Data

end MillerPruneCone

/-! ### The pruned cones form a Miller tree

A node outside the changed cones keeps every immediate successor unless
it is the root s of the operation. At s the retained family witnesses
unbounded splitting. Within a changed cone the chosen tree decides all
further splitting. -/

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

namespace Outside

theorem root (s m : ZFSet.{u}) : Outside s m s :=
  fun i _ _ ↦ snoc_not_subset_self s i

theorem mem (ho : Outside s m u) (hu : u ∈ T) : u ∈ prune T s m J F :=
  ZFSet.mem_sep.mpr ⟨hu, fun i hi hmi hsu ↦ (ho i hi hmi hsu).elim⟩

theorem before (ho : Outside s m u) (hs : s ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hv : v ∈ finSeqs ZFSet.omega) (huv : u ⊆ v)
    (hi : i ∈ ZFSet.omega) (hmi : m ∈ i) (hsv : snoc s i ⊆ v) : u ⊆ s := by
  have hus := (finSeqs_prefix_linear hu (snoc_mem_finSeqs hs hi) hv huv hsv).resolve_right
    (ho _ hi hmi)
  exact ((subset_snoc_iff hu hs hi).mp hus).resolve_left fun he ↦
    ho _ hi hmi (he ▸ fun _ hx ↦ hx)

theorem child (ho : Outside s m u) (hs : s ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hne : u ≠ s) (hk : k ∈ ZFSet.omega) :
    Outside s m (snoc u k) := by
  intro i hi hmi hsub
  have hus := ho.before hs hu (snoc_mem_finSeqs hu hk) (subset_snoc _ _) hi hmi hsub
  have hsu := ((subset_snoc_iff hs hu hk).mp
    (fun _ hx ↦ hsub (subset_snoc s i hx))).resolve_left (fun he ↦
      snoc_not_subset_self s i (he.symm ▸ hsub))
  exact hne (ZFSet.ext fun _ ↦ ⟨fun h ↦ hus h, fun h ↦ hsu h⟩)

theorem inside_of_not (h : ¬ Outside s m u) :
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ snoc s i ⊆ u := by
  by_contra hh
  exact h fun i hi hmi hsub ↦ hh ⟨i, hi, hmi, hsub⟩

end Outside

namespace Data

variable (h : Data M T s J F)
include h

theorem outside_split (ho : Outside s m u) (hu : u ∈ T) (hsp : MillerSplit T u) :
    MillerSplit (prune T s m J F) u := by
  by_cases he : u = s
  · subst u
    exact h.split
  intro N hn
  obtain ⟨k, hk, hnk, hchild⟩ := hsp _ hn
  exact ⟨k, hk, hnk, (ho.child (h.tree.2.1 h.base) (h.tree.2.1 hu) he hk).mem hchild⟩

theorem extend_split (hu : u ∈ prune T s m J F) :
    ∃ v ∈ prune T s m J F, u ⊆ v ∧ MillerSplit (prune T s m J F) v := by
  by_cases ho : Outside s m u
  · by_cases hus : u ⊆ s
    · exact ⟨s, (Outside.root _ _).mem h.base, hus, h.split⟩
    have ht := (h.mem_iff.mp hu).1
    obtain ⟨v, hv, huv, hsp⟩ := h.tree.exists_split ht
    have hvo : Outside s m v := fun _ hi hmi hsub ↦ hus
      (ho.before (h.tree.2.1 h.base) (h.tree.2.1 ht) (h.tree.2.1 hv) huv hi hmi hsub)
    exact ⟨v, hvo.mem hv, huv, h.outside_split hvo hv hsp⟩
  obtain ⟨i, hi, hmi, hsu⟩ := Outside.inside_of_not ho
  obtain ⟨hij, hf⟩ := (h.mem_iff.mp hu).2 _ hi hmi hsu
  obtain ⟨v, hv, huv, hsp⟩ := (h.piece hij).exists_split hf
  exact ⟨v, h.piece_survives hij hv, huv, hsp.mono (h.piece_survives hij)⟩

theorem pruned_tree (hm : m ∈ ZFSet.omega) : IsMillerTree M (prune T s m J F) := by
  refine ⟨h.internal hm, fun _ hu ↦ h.tree.2.1 (h.mem_iff.mp hu).1,
    ?_, ?_, fun _ hu ↦ h.extend_split hu, ?_⟩
  · exact Outside.mem (s := s) (m := m) (fun i _ _ hsub ↦
      snoc_not_subset_self s i (fun _ hx ↦ ZFSet.empty_subset _ (hsub hx))) h.tree.2.2.1
  · intro v hv u hu huv
    obtain ⟨ht, hr⟩ := h.mem_iff.mp hv
    refine h.mem_iff.mpr ⟨h.tree.prefix_mem ht hu huv, fun i hi hmi hsu ↦ ?_⟩
    obtain ⟨hij, hfv⟩ := hr i hi hmi (fun _ hx ↦ huv (hsu hx))
    exact ⟨hij, (h.piece hij).prefix_mem hfv hu huv⟩
  intro u hu j hj k hk hne hj' hk'
  by_cases ho : Outside s m u
  · have htu := (h.mem_iff.mp hu).1
    exact h.outside_split ho htu (h.tree.split_of_two htu hj hk hne
      (h.mem_iff.mp hj').1 (h.mem_iff.mp hk').1)
  obtain ⟨i, hi, hmi, hsu⟩ := Outside.inside_of_not ho
  obtain ⟨hij, hf⟩ := (h.mem_iff.mp hu).2 _ hi hmi hsu
  have hjf := ((h.mem_iff.mp hj').2 _ hi hmi (fun _ hx ↦ subset_snoc u j (hsu hx))).2
  have hkf := ((h.mem_iff.mp hk').2 _ hi hmi (fun _ hx ↦ subset_snoc u k (hsu hx))).2
  exact ((h.piece hij).split_of_two hf hj hk hne hjf hkf).mono (h.piece_survives hij)

end Data

end MillerPruneCone

/-! ### Preserving a Miller fusion level while pruning a tail of one split

Choose the cutoff at an available child strictly above the fusion parameter.
Every reserved child at the split has index at most the cutoff. No protected
split lies inside a cone where the pruning makes a change. -/

section

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

variable {n : ZFSet.{u}}

omit [TransitiveModel M] in
/-- All protected splits are outside the changed cones. -/
theorem protected_outside (hT : IsMillerTree M T) (hs : s ∈ T) (hsp : MillerSplit T s)
    (hm : m ∈ ZFSet.omega) (hnm : n ∈ m) (hu : MillerProtected n T u) :
    Outside s m u := by
  intro i hi hmi hsub
  have hsu : s ⊆ u := fun _ hx ↦ hsub (subset_snoc _ _ hx)
  have hne : s ≠ u := by
    rintro rfl
    exact snoc_not_subset_self _ _ hsub
  obtain ⟨t, -, hb, hst, -, -⟩ := hu.earlier hT hs hsp hsu hne
  have hp := (hb.subset hst).protected hs hsp
  have hc := hT.prefix_mem hu.mem (snoc_mem_finSeqs (hT.2.1 hs) hi) hsub
  have hnot : ¬ MillerBounded n (snoc s i) := fun h ↦
    ZFSet.mem_irrefl i ((isOrdinal_omega.mem hi).isTransitive _ hmi
      ((isOrdinal_omega.mem hm).isTransitive _ hnm h.snoc_index))
  exact (hp.site hi hc hnot).not_below hT hu hsub

/-- The fusion order at n allows this pruning whenever m is an available
index above n. -/
theorem Data.keep (h : Data M T s J F) (hsp : MillerSplit T s)
    (hm : m ∈ ZFSet.omega) (hnm : n ∈ m) (hc : snoc s m ∈ T) :
    MillerLeAt M n (prune T s m J F) T := by
  refine ⟨millerPoset_le_iff.mpr ⟨h.pruned_tree hm, h.tree, ZFSet.sep_subset⟩, ?_⟩
  intro u hu hp
  have ho := protected_outside h.tree h.base hsp hm hnm hp
  refine ⟨h.outside_split ho hu hp.split, fun k hk hr ↦ ?_⟩
  by_cases he : u = s
  · subst u
    refine Outside.mem (s := s) (m := m) ?_ hr.child
    intro i _ hmi hsub
    have heq : i = k := snoc_index_eq_of_subset (h.tree.2.1 hr.child) hsub (fun _ hx ↦ hx)
    subst i
    obtain ⟨p, hpn, hnext⟩ := hr
    have hpm := (isOrdinal_omega.mem hm).isTransitive _ hnm hpn
    exact hnext.2.2 m hmi ((isOrdinal_omega.mem hm).isTransitive _ hpm) hc
  exact (ho.child (h.tree.2.1 h.base) (h.tree.2.1 hu) he hk).mem hr.child

end MillerPruneCone

/-- At a split of a Miller tree, prune all sufficiently large children
to an unbounded family of prescribed refinements while preserving the
fusion order at n. The split itself need not be protected. -/
theorem miller_prune_cone {T n s J F X : ZFSet.{u}} (hT : IsMillerTree M T)
    (hn : n ∈ ZFSet.omega) (hs : s ∈ T) (hsp : MillerSplit T s)
    (hj : J ∈ M) (hi : IsInfiniteSubOmega J) (hc : ∀ i ∈ J, snoc s i ∈ T)
    (hf : F ∈ M) (hF : ZFSet.IsFunc J X F)
    (hle : ∀ i ∈ J, (millerPoset M).Le (apply F i) (subtreeAt T (snoc s i))) :
    ∃ S, MillerLeAt M n S T ∧ ∃ m ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega,
      m ∈ i → snoc s i ∈ S → i ∈ J ∧ subtreeAt S (snoc s i) ⊆ apply F i := by
  have h : MillerPruneCone.Data M T s J F := ⟨hT, hs, hj, hi, hc, hf, isFunction_of_isFunc hF,
    dom_eq_of_isFunc hF, hle⟩
  obtain ⟨m, hm, hnm, hchild⟩ := hsp _ hn
  exact ⟨_, h.keep hsp hm hnm hchild, m, hm, fun _ hki hmk ↦ h.cone_subset hki hmk⟩

end

end TopologyByExample.Forcing
