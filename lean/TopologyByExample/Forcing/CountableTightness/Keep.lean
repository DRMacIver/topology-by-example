/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.CountableTightness.Zones
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.TreePoset.Params
import TopologyByExample.Forcing.Miller.Cardinals

/-!
# Zones inside uncountably many boxes of a promise

Let `T` be the zone of a track, and let `f` be a promise in the submodel. We show that some smaller
zone is contained in uncountably many of the boxes of `f`. Each limit `t` of the track belongs to
uncountably many of these boxes. By the countable local pi-base of the set of limits at `t` there
is one box `p` which contains a limit, and such that all limits in `p` belong to uncountably many
boxes of `f`. We take a track with boxes around a limit in `p`. For each of the uncountably many
boxes, almost all closures of the boxes of the new track are contained in it, at the closed sets
with the limit numbers. By the uniformity property we can take smaller numbers.

We also show that at each index of the submodel some smaller zone is separated from one of the
closed sets.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit PartitionTight

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K N T W ζ f b d e i k o p s t v w x y z β γ θ υ : ZFSet.{u}}

/-- At the index `i` some closed set of the sequence is disjoint from the closure of `T`. -/
def ApartAt (V : Set ZFSet.{u}) [TransitiveModel V] (U A i T : ZFSet.{u}) : Prop :=
  ∃ z ∈ aleph1In V, ∀ x ∈ aleph1In V, At A i z x →
    ∃ γ ∈ aleph1In V, At U i γ x ∧ ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ T → ¬ At U i γ y

/-- The sequence of numbers on a smaller set. -/
private theorem exists_heights (Z : Heights V K ζ) (hN : N ∈ V) (hNω : N ⊆ ZFSet.omega) :
    ∃ η ∈ V, ZFSet.IsFunc N (aleph1In V) η ∧ ∀ k ∈ N, apply η k = apply ζ k := by
  have hζ := Z.mem
  obtain ⟨η, hη, hηf, h⟩ := exists_selector_of_definable hN (aleph1In_mem (M := V))
    (P := fun k z ↦ ZFSet.pair k z ∈ ζ) (by zfdef) fun k hk ↦
      ⟨_, Z.aleph1 (hNω hk), (Z.pair_iff (hNω hk)).mpr rfl⟩
  exact ⟨η, hη, hηf, fun k hk ↦ (Z.pair_iff (hNω hk)).mp (h k hk)⟩

/-- The indices of a promise in the submodel belong to the submodel. -/
theorem promise_indices (hX : X ∈ V) (hK : Model V θ K) (hf : f ∈ proms V X U A) (hfK : f ∈ K) :
    ∃ w ∈ finSubsetsIn V X, w ⊆ K ∧ BoxesOn V X U A w f := by
  obtain ⟨-, hfs, ⟨w, hw, hfw⟩, hfo⟩ := (mem_proms hX).mp hf
  refine ⟨w, hw, ?_, hfw⟩
  obtain ⟨z, -, b, -, hzb, -⟩ := hfo ∅ (omega_subset_aleph1In ZFSet.omega_zero)
  obtain ⟨e, heK, he⟩ := hK.pick hfK ⟨_, hzb⟩
  obtain ⟨z', hz', b', hb', rfl⟩ := ZFSet.mem_prod.mp (hfs he)
  have hsub := hK.countable_subset (hK.unpair heK).2 (isCountableIn_of_finite
    (trans (boxes_mem hX) hb') ((mem_boxes hX).mp hb').2)
  exact fun i hi ↦ (hK.unpair (hsub (pair_apply_mem_of_isFunc (hfw z' hz' b' hb' he).1 hi))).1

namespace Tame

variable (S : Tame V X U A)

include S

omit S in
/-- The set of limits is closed. -/
private theorem limits_closed :
    ∀ t ∈ tuples V X v, t ∉ ZFSet.sep (Limit V X U A ζ v W) (tuples V X v) →
      ∃ o ∈ tuples V X v, Within V X U t ∅ o ∧
        ∀ s ∈ ZFSet.sep (Limit V X U A ζ v W) (tuples V X v), ¬ Within V X U s ∅ o := by
  intro t ht hn
  by_contra! hno
  refine hn (ZFSet.mem_sep.mpr ⟨ht, fun o ho hto ↦ ?_⟩)
  obtain ⟨s, hs, hso⟩ := hno o ho hto
  exact (ZFSet.mem_sep.mp hs).2 o ho hso

/-- Late limits belong to uncountably many boxes of a promise in the submodel. -/
private theorem often_limit (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (Z : Heights V K ζ) (hv : v ∈ finSubsetsIn V X) (hw : w ∈ finSubsetsIn V X)
    (hwK : w ⊆ K) (hwv : w ⊆ v) (hf : f ∈ proms V X U A) (hfK : f ∈ K)
    (hfw : BoxesOn V X U A w f) (ht : t ∈ tuples V X v) (h : Limit V X U A ζ v W t) :
    Often V X (Within V X U t ∅) f := by
  have hX := S.index_mem
  have hne : ∃ x, x ∈ K := ⟨X, hXK⟩
  have h1 := hK.aleph1 hXK
  have h0 := elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 hne
  have hB : boxes V X ∈ K := model_finSubsets_mem hK (model_prod_mem hK hXK h1)
  have hwK' : w ∈ K := hK.finite_mem hXK ((mem_finSubsetsIn_iff hX).mp hw).2 fun _ h ↦ hwK h
  let R (a : ZFSet.{u}) : Prop := ∀ t ∈ boxes V X, ((∀ i ∈ X, ∀ γ ∈ aleph1In V,
      ZFSet.pair i γ ∈ t → i ∈ w) ∧ ∀ i ∈ w, ∃ γ ∈ aleph1In V, ZFSet.pair i γ ∈ t ∧
        ∀ β ∈ aleph1In V, ZFSet.pair i β ∈ t → β = γ) →
    (∀ i ∈ w, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ t → ZFSet.pair i (ZFSet.pair a x) ∈ A) →
      ∀ γ ∈ aleph1In V, ∃ z ∈ aleph1In V, ∃ b ∈ boxes V X, ZFSet.pair z b ∈ f ∧
        (∀ i ∈ X, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ t → ZFSet.pair i x ∉ (∅ : ZFSet.{u}) →
          ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b → ZFSet.pair i (ZFSet.pair γ x) ∈ U) ∧ γ ∈ z
  obtain ⟨a, ha, haP⟩ := S.safe w hw f hf hfw
  obtain ⟨a', ha'K, ha'⟩ := hK.pick (sep_mem_model hK h1 (R := R) (by unfold R; bdef hne))
    ⟨a, ZFSet.mem_sep.mpr ⟨ha, fun t ht h2 h3 ↦ haP t ht
      ⟨(Spaces.isFunc_iff ((mem_boxes hX).mp ht).1).mpr h2, h3⟩⟩⟩
  obtain ⟨ha', hR⟩ := ZFSet.mem_sep.mp ha'
  obtain ⟨t', ht', htt⟩ := exists_tuple hX hw (P := fun i γ ↦ γ = apply t i) fun i hi ↦
    ⟨_, tuple_apply_mem ht (hwv hi), rfl⟩
  have hc := S.limit_chooses Z hv ht h ha' ha'K
  have ho : Often V X (Within V X U t' ∅) f := hR t' (mem_tuples.mp ht').1
    ((Spaces.isFunc_iff ((mem_boxes hX).mp (mem_tuples.mp ht').1).1).mp (mem_tuples.mp ht').2)
      fun i hi x hx hix ↦ by
        obtain ⟨-, rfl⟩ := (pair_mem_tuple ht').mp hix
        rw [htt i hi]
        exact hc.2 i (hwv hi) _ (tuple_apply_mem ht (hwv hi))
          ((pair_mem_tuple ht).mpr ⟨hwv hi, rfl⟩)
  intro γ hγ
  obtain ⟨z, hz, b, hb, hzb, hw', hγz⟩ := ho γ hγ
  have hbt := mem_tuples.mpr ⟨hb, (hfw z hz b hb hzb).1⟩
  refine ⟨z, hz, b, hb, hzb, (within_iff hX hv hwv ht hbt).mpr fun i hi ↦ ?_, hγz⟩
  rw [← htt i hi]
  exact (within_iff hX hw (fun _ h ↦ h) ht' hbt).mp hw' i hi

/-- Suppose that all limits in the box `p` belong to `o`, and that the closures of the boxes `β k`
are contained in `p` and in boxes of the track. Then almost all of these closures are contained
in `o` at the limit numbers. -/
private theorem eventually_inside (Z : Heights V K ζ) (hv : v ∈ finSubsetsIn V X)
    (hN : N ∈ V) (hNi : IsInfiniteSubOmega N) (hβV : β ∈ V)
    (hβ : ZFSet.IsFunc N (tuples V X v) β) (hυ : ZFSet.IsFunc N (aleph1In V) υ)
    {q : ZFSet.{u}} (hq : q ∈ tuples V X v) (hp : p ∈ tuples V X v) (hqp : Inside V X U A q ∅ p)
    (h : ∀ k ∈ N, apply β k ∈ K ∧ apply υ k ∈ apply ζ k ∧
        Meets V X U A (apply ζ k) (apply β k) ∧ Inside V X U A (apply β k) (apply υ k) q ∧
          ∃ b ∈ tuples V X v, ∃ y ∈ aleph1In V, ZFSet.pair k (ZFSet.pair b y) ∈ W ∧
            y ⊆ apply υ k ∧ Inside V X U A (apply β k) (apply υ k) b)
    (ho : o ∈ tuples V X v) (hpo : ∀ s ∈ tuples V X v, Limit V X U A ζ v W s →
      Within V X U s ∅ p → Within V X U s ∅ o) :
    ∃ n ∈ ZFSet.omega, ∀ k ∈ N, n ∈ k → Inside V X U A (apply β k) (apply ζ k) o := by
  by_contra! hno
  have hX := S.index_mem
  have hU := S.open_mem
  have hA := S.closed_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have hvV := mem_of_mem_finSubsetsIn hX hv
  have h4 := tuples_mem hX hvV
  have h5 := S.definable_within
  have h6 := definable_inside S.toSpaces
  have hoV := trans h4 ho
  have hζ := Z.mem
  let N' := ZFSet.sep (fun k ↦ ∃ b ∈ tuples V X v, ∃ z ∈ aleph1In V, ZFSet.pair k b ∈ β ∧
    ZFSet.pair k z ∈ ζ ∧ ¬ Inside V X U A b z o) N
  have hN' : N' ∈ V := sep_mem_of_definable (by zfdef [h6]) hN
  have hN'N : N' ⊆ N := ZFSet.sep_subset
  have hN'm {k} (hk : k ∈ N') : ¬ Inside V X U A (apply β k) (apply ζ k) o := by
    obtain ⟨hkN, b, -, z, -, hkb, hkz, h⟩ := ZFSet.mem_sep.mp hk
    obtain ⟨-, rfl⟩ := (pair_mem_func hβ).mp hkb
    rwa [(Z.pair_iff (hNi.1 hkN)).mp hkz] at h
  have hN'i : IsInfiniteSubOmega N' := by
    refine ⟨fun k hk ↦ hNi.1 (hN'N hk), fun n hn ↦ ?_⟩
    obtain ⟨k, hk, hnk, h'⟩ := hno n hn
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, _, apply_mem_codomain hβ hk, _, Z.aleph1 (hNi.1 hk),
      pair_apply_mem_of_isFunc hβ hk, (Z.pair_iff (hNi.1 hk)).mpr rfl, h'⟩, hnk⟩
  -- points of the closures outside `o`
  obtain ⟨s, hs, hsf, hsP⟩ := exists_selector_of_definable hN' h4 (P := fun k s ↦
    ¬ Within V X U s ∅ o ∧ ∀ b ∈ tuples V X v, ∀ z ∈ aleph1In V, ZFSet.pair k b ∈ β →
      ZFSet.pair k z ∈ ζ → ∀ i ∈ v, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ s →
        ZFSet.pair i (ZFSet.pair z x) ∈ A ∧ ∀ γ ∈ aleph1In V, ZFSet.pair i γ ∈ b →
          ∀ η ∈ aleph1In V, ZFSet.pair i (ZFSet.pair η x) ∈ U → ∃ y ∈ aleph1In V,
            ZFSet.pair i (ZFSet.pair η y) ∈ U ∧ ZFSet.pair i (ZFSet.pair γ y) ∈ U)
              (by zfdef [h5]) fun k hk ↦ by
    have hkN := hN'N hk
    have hb := apply_mem_codomain hβ hkN
    have hn := hN'm hk
    rw [inside_iff hX hv hb ho] at hn
    unfold InsideAt at hn
    push Not at hn
    obtain ⟨i, hi, x, hx, hxA, hxo, hxb⟩ := hn
    have hm := (meets_iff hX hv hb).mp (h k hkN).2.2.1
    obtain ⟨s, hs, hsP⟩ := exists_tuple hX hv (P := fun j y ↦ (j = i → y = x) ∧
      At A j (apply ζ k) y ∧ ∀ η ∈ aleph1In V, At U j η y → ∃ y' ∈ aleph1In V, At U j η y' ∧
        At U j (apply (apply β k) j) y') fun j hj ↦ by
          by_cases hji : j = i
          · subst hji
            exact ⟨x, hx, fun _ ↦ rfl, hxA, hxb⟩
          · obtain ⟨y, hy, h3, h4⟩ := hm j hj
            exact ⟨y, hy, fun h ↦ (hji h).elim, h3, fun η _ h ↦ ⟨y, hy, h, h4⟩⟩
    refine ⟨s, hs, fun hw ↦ ?_, fun b _ z _ hkb hkz j hj y _ hjy ↦ ?_⟩
    · have h3 := (within_iff hX hv (fun _ h ↦ h) hs ho).mp hw i hi
      rw [(hsP i hi).1 rfl] at h3
      exact hxo h3
    · obtain ⟨-, rfl⟩ := (pair_mem_func hβ).mp hkb
      obtain rfl := (Z.pair_iff (hNi.1 hkN)).mp hkz
      obtain ⟨-, rfl⟩ := (pair_mem_tuple hs).mp hjy
      refine ⟨(hsP j hj).2.1, fun γ _ hγ ↦ ?_⟩
      obtain ⟨-, rfl⟩ := (pair_mem_tuple hb).mp hγ
      exact (hsP j hj).2.2
  have hkey {k e y} (hk : k ∈ N') (he : e ∈ tuples V X v) (hy : y ∈ aleph1In V)
      (hyz : y ⊆ apply ζ k) (hin : Inside V X U A (apply β k) y e) :
      Within V X U (apply s k) ∅ e := by
    have hkN := hN'N hk
    have hz := Z.aleph1 (hNi.1 hkN)
    have hb := apply_mem_codomain hβ hkN
    have hst := apply_mem_codomain hsf hk
    refine (within_iff hX hv (fun _ h ↦ h) hst he).mpr fun i hi ↦ ?_
    by_contra hn
    obtain ⟨h7, h8⟩ := (hsP k hk).2 _ hb _ hz (pair_apply_mem_of_isFunc hβ hkN)
      ((Z.pair_iff (hNi.1 hkN)).mpr rfl) i hi _ (tuple_apply_mem hst hi)
        ((pair_mem_tuple hst).mpr ⟨hi, rfl⟩)
    obtain ⟨η, hη, h9, h10⟩ := (inside_iff hX hv hb he).mp hin i hi _ (tuple_apply_mem hst hi)
      (S.closed_le (subset_of_mem_finSubsetsIn hX hv hi) hz hyz hy (tuple_apply_mem hst hi) h7) hn
    obtain ⟨y', hy', h11, h12⟩ := h8 _ (tuple_apply_mem hb hi) ((pair_mem_tuple hb).mpr ⟨hi, rfl⟩)
      η hη h9
    exact h10 y' hy' h11 h12
  have hυz {k} (hk : k ∈ N) : apply υ k ∈ aleph1In V ∧ apply υ k ⊆ apply ζ k :=
    ⟨apply_mem_codomain hυ hk, (isOrdinal_aleph1In.mem (Z.aleph1 (hNi.1 hk))).isTransitive _
      (h k hk).2.1⟩
  obtain ⟨t, ht, htl, htc⟩ := S.exists_limit (W := W) Z hv hN' hN'i hs hsf fun k hk ↦ by
    have hkN := hN'N hk
    have hst := apply_mem_codomain hsf hk
    obtain ⟨-, -, -, -, b, hb, y, hy, hkW, -, hin⟩ := h k hkN
    exact ⟨⟨(mem_tuples.mp hst).2, fun i hi x hx hix ↦ ((hsP k hk).2 _
      (apply_mem_codomain hβ hkN) _ (Z.aleph1 (hNi.1 hkN)) (pair_apply_mem_of_isFunc hβ hkN)
        ((Z.pair_iff (hNi.1 hkN)).mpr rfl) i hi x hx hix).1⟩, b, (mem_tuples.mp hb).1, y, hy, hkW,
          hkey hk hb (hυz hkN).1 (hυz hkN).2 hin⟩
  -- the cluster point belongs to `p`
  have htp : Within V X U t ∅ p := by
    refine (within_iff hX hv (fun _ h ↦ h) ht hp).mpr fun i hi ↦ ?_
    by_contra hn
    have hiX := subset_of_mem_finSubsetsIn hX hv hi
    obtain ⟨η, hη, h7, h8⟩ := (inside_iff hX hv hq hp).mp hqp i hi _ (tuple_apply_mem ht hi)
      (S.zero i hiX _ (tuple_apply_mem ht hi)) hn
    obtain ⟨e, he, heP⟩ := exists_tuple hX hv (P := fun j β ↦ At U j β (apply t j) ∧
      (j = i → β = η)) fun j hj ↦ by
        by_cases hji : j = i
        · subst hji
          exact ⟨η, hη, h7, fun _ ↦ rfl⟩
        · obtain ⟨β, hβ, h⟩ :=
            S.cover j (subset_of_mem_finSubsetsIn hX hv hj) _ (tuple_apply_mem ht hj)
          exact ⟨β, hβ, h, fun h ↦ (hji h).elim⟩
    obtain ⟨k, hk, -, hke⟩ := htc e he ((within_iff hX hv (fun _ h ↦ h) ht he).mpr
      fun j hj ↦ (heP j hj).1) _ ZFSet.omega_zero
    have hst := apply_mem_codomain hsf hk
    have h9 := (within_iff hX hv (fun _ h ↦ h) hst he).mp hke i hi
    rw [(heP i hi).2 rfl] at h9
    have hkN := hN'N hk
    exact h8 _ (tuple_apply_mem hst hi) h9 ((within_iff hX hv (fun _ h ↦ h) hst hq).mp
      (hkey hk hq (hυz hkN).1 (hυz hkN).2 (h k hkN).2.2.2.1) i hi)
  obtain ⟨k, hk, -, hko⟩ := htc o ho (hpo t ht htl htp) _ ZFSet.omega_zero
  exact (hsP k hk).1 hko

/-- **Keeping a promise.** Some smaller zone is contained in uncountably many boxes of a given
promise in the submodel. -/
theorem exists_keep (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (Z : Heights V K ζ) (hf : f ∈ proms V X U A) (hfK : f ∈ K) (hT : Good V X U A K ζ T) :
    ∃ T' ∈ powersetIn V (cells V X), Good V X U A K ζ T' ∧ (∀ i ∈ X, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ T' → ZFSet.pair i x ∈ T) ∧ Often V X (Within V X U T' ∅) f := by
  have hX := S.index_mem
  have hU := S.open_mem
  have hA := S.closed_mem
  have hKV := hK.elem.1
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have h5 := S.definable_within
  have h6 := definable_inside S.toSpaces
  have hζ := Z.mem
  obtain ⟨v₀, hv₀, hv₀K, W₀, hW₀, hW₀t, hTm⟩ := hT
  obtain ⟨w, hw, hwK, hfw⟩ := promise_indices hX hK hf hfK
  have hfV := hK.trans hfK
  have hv : v₀ ∪ w ∈ finSubsetsIn V X := by
    obtain ⟨h7, h8⟩ := (mem_finSubsetsIn_iff hX).mp hv₀
    obtain ⟨h9, h10⟩ := (mem_finSubsetsIn_iff hX).mp hw
    exact (mem_finSubsetsIn_iff hX).mpr ⟨fun x hx ↦ (ZFSet.mem_union.mp hx).elim (h7 ·) (h9 ·),
      (h8.union h10).subset fun x hx ↦ ZFSet.mem_union.mp hx⟩
  set v := v₀ ∪ w
  have hvK : v ⊆ K := fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hv₀K ·) (hwK ·)
  have hwv : w ⊆ v := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  obtain ⟨W, hWV, hW, hWz⟩ := S.exists_extend hK hXK hUK hAK Z hv₀ hv hvK
    (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hW₀ hW₀t
  have hWV' := ((mem_trips hX).mp hWV).1
  have hvV := mem_of_mem_finSubsetsIn hX hv
  have h4 := tuples_mem hX hvV
  -- a box with uncountably many boxes around its limits
  obtain ⟨t, ht, htl⟩ := S.exists_limit_track Z hv hWV hW
  set L := ZFSet.sep (Limit V X U A ζ v W) (tuples V X v) with hLdef
  have hL : L ∈ V := sep_mem_of_definable (S.definable_limit hζ hv hWV') h4
  have hLs : L ⊆ tuples V X v := ZFSet.sep_subset
  obtain ⟨P, hP, hPs, hPc, hPL, hPt⟩ := S.local_pibase v hv L hL hLs limits_closed t
    (ZFSet.mem_sep.mpr ⟨ht, htl⟩)
  have ho := S.often_limit hK hXK hUK hAK Z hv hw hwK hwv hf hfK hfw ht htl
  let R (p z : ZFSet.{u}) : Prop := ∃ e ∈ boxes V X, ZFSet.pair z e ∈ f ∧ ∃ o ∈ tuples V X v,
    Inside V X U A o ∅ e ∧ ∀ s ∈ L, Within V X U s ∅ p → Within V X U s ∅ o
  have hR : Definable2 V R := by unfold R; zfdef [h5, h6]
  obtain ⟨p, hpP, hpR⟩ := exists_unbounded_piece hP hPc (A := ZFSet.sep (fun z ↦ ∃ e ∈ boxes V X,
    ZFSet.pair z e ∈ f ∧ Within V X U t ∅ e) (aleph1In V)) (sep_mem_of_definable
      (by have := trans h4 ht; zfdef [h5]) h1) hR (fun γ hγ ↦ by
        obtain ⟨z, hz, e, he, hze, hte, hγz⟩ := ho γ hγ
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, e, he, hze, hte⟩, hγz⟩) ZFSet.sep_subset fun z hz ↦ by
      obtain ⟨hz, e, he, hze, hte⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨o, ho, hto, hoe⟩ := S.exists_nest hv ht hwv
        (mem_tuples.mpr ⟨he, (hfw z hz e he hze).1⟩) hte
      obtain ⟨p, hp, h⟩ := hPt o ho hto
      exact ⟨p, hp, e, he, hze, o, ho, hoe, h⟩
  -- a track around a limit in this box
  obtain ⟨s, hsL, hsp⟩ := hPL p hpP
  obtain ⟨hst, hsl⟩ := ZFSet.mem_sep.mp hsL
  obtain ⟨q, hq, hsq, hqp⟩ := S.exists_nest hv hst (fun _ h ↦ h) (hPs hpP) hsp
  obtain ⟨N, hN, hNi, β, hβV, hβ, υ, hυV, hυ, hrun⟩ := S.exists_around hK hXK hUK hAK Z hv hvK hWV
    hW hsl hq hsq
  obtain ⟨η, hη, hηf, hηζ⟩ := exists_heights Z hN hNi.1
  obtain ⟨r, hr, hrf, hrη, hrP⟩ := S.uniform v hv N hN hNi η hη hηf
    (fun k hk ↦ by rw [hηζ k hk]; exact Z.lim k (hNi.1 hk)) β hβV hβ
  obtain ⟨μ, hμ, hμf, hμP⟩ := exists_selector_of_definable hN h1 (P := fun k m ↦
    (∀ y ∈ aleph1In V, ZFSet.pair k y ∈ υ → y ⊆ m) ∧ (∀ y ∈ aleph1In V, ZFSet.pair k y ∈ r →
      y ⊆ m) ∧ ∀ z ∈ aleph1In V, ZFSet.pair k z ∈ ζ → m ∈ z) (by zfdef) fun k hk ↦ by
    have hz := Z.aleph1 (hNi.1 hk)
    obtain ⟨m, hm, h7, h8⟩ := exists_max_mem hz (hrun k hk).2.1 (hηζ k hk ▸ hrη k hk)
    refine ⟨m, isOrdinal_aleph1In.isTransitive.mem_trans hm hz, fun y _ hy ↦ ?_, fun y _ hy ↦ ?_,
      fun z _ hkz ↦ ?_⟩
    · rwa [((pair_mem_func hυ).mp hy).2]
    · rwa [((pair_mem_func hrf).mp hy).2]
    · rwa [(Z.pair_iff (hNi.1 hk)).mp hkz]
  have hμ' {k} (hk : k ∈ N) : apply υ k ⊆ apply μ k ∧ apply r k ⊆ apply μ k ∧
      apply μ k ∈ apply ζ k :=
    ⟨(hμP k hk).1 _ (apply_mem_codomain hυ hk) (pair_apply_mem_of_isFunc hυ hk),
      (hμP k hk).2.1 _ (apply_mem_codomain hrf hk) (pair_apply_mem_of_isFunc hrf hk),
      (hμP k hk).2.2 _ (Z.aleph1 (hNi.1 hk)) ((Z.pair_iff (hNi.1 hk)).mpr rfl)⟩
  -- one bound for uncountably many boxes of the promise
  let R' (n z : ZFSet.{u}) : Prop := ∃ e ∈ boxes V X, ZFSet.pair z e ∈ f ∧ ∀ k ∈ N, n ∈ k →
    ∀ b ∈ tuples V X v, ∀ y ∈ aleph1In V, ZFSet.pair k b ∈ β → ZFSet.pair k y ∈ μ →
      Inside V X U A b y e
  have hR' : Definable2 V R' := by unfold R'; zfdef [h6]
  obtain ⟨n, hn, hnR⟩ := exists_unbounded_piece hω isCountableIn_omega (A := ZFSet.sep (R p)
    (aleph1In V)) (sep_mem_of_definable (by
      have := trans h4 (hPs hpP)
      unfold R
      zfdef [h5, h6]) h1) hR' (fun γ hγ ↦ by
        obtain ⟨z, hz, h7, h8⟩ := hpR γ hγ
        exact ⟨z, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hz).1, h7⟩, h8⟩) ZFSet.sep_subset
          fun z hz ↦ by
      obtain ⟨hz, e, he, hze, o, ho, hoe, hop⟩ := ZFSet.mem_sep.mp hz
      obtain ⟨n₁, hn₁, h7⟩ := S.eventually_inside Z hv hN hNi hβV hβ hυ hq (hPs hpP) hqp hrun ho
        fun s hs hsl ↦ hop s (ZFSet.mem_sep.mpr ⟨hs, hsl⟩)
      obtain ⟨n₂, hn₂, h8⟩ := hrP o ho e he hoe
      obtain ⟨n, hn, h9, h10⟩ := MillerApproximationIn.upper hn₁ hn₂
      obtain ⟨n', hn', h11⟩ : ∃ n' ∈ ZFSet.omega, n ∈ n' :=
        ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _⟩
      refine ⟨n', hn', e, he, hze, fun k hk hnk b _ y _ hb hy ↦ ?_⟩
      obtain ⟨-, rfl⟩ := (pair_mem_func hβ).mp hb
      obtain ⟨-, rfl⟩ := (pair_mem_func hμf).mp hy
      have hkω := hNi.1 hk
      have hnk' := mem_trans_of_mem_omega hkω h11 hnk
      have hlt {m} (hm : m ∈ ZFSet.omega) (hmn : m ⊆ n) : m ∈ k := by
        rcases (isOrdinal_omega.mem hm).subset_iff_eq_or_mem (isOrdinal_omega.mem hn) |>.mp hmn
          with rfl | h
        exacts [hnk', mem_trans_of_mem_omega hkω h hnk']
      have h12 := h8 k hk (hlt hn₂ h10)
      rw [hηζ k hk] at h12
      exact S.inside_anti (apply_mem_codomain hμf hk) (apply_mem_codomain hrf hk) (hμ' hk).2.1
        (h12 (h7 k hk (hlt hn₁ h9)))
  -- the new zone
  let N' := ZFSet.sep (fun k ↦ n ∈ k) N
  have hN' : N' ∈ V := sep_mem_of_definable (by have := trans hω hn; zfdef) hN
  have hN'i : IsInfiniteSubOmega N' := by
    refine ⟨fun k hk ↦ hNi.1 (ZFSet.mem_sep.mp hk).1, fun m hm ↦ ?_⟩
    obtain ⟨j, hj, h7, h8⟩ := MillerApproximationIn.upper hm hn
    obtain ⟨k, hk, hjk⟩ := hNi.2 _ (ZFSet.omega_succ hj)
    have hjk' := mem_trans_of_mem_omega (hNi.1 hk) (ZFSet.mem_insert _ _) hjk
    have hlt {m} (hm : m ∈ ZFSet.omega) (hmn : m ⊆ j) : m ∈ k := by
      rcases (isOrdinal_omega.mem hm).subset_iff_eq_or_mem (isOrdinal_omega.mem hj) |>.mp hmn
        with rfl | h
      exacts [hjk', mem_trans_of_mem_omega (hNi.1 hk) h hjk']
    exact ⟨k, ZFSet.mem_sep.mpr ⟨hk, hlt hn h8⟩, hlt hm h7⟩
  obtain ⟨T', hT', hT'g, hT'm⟩ := S.exists_good hKV Z hv hvK hN' hN'i ZFSet.sep_subset hβV hβ hμ hμf
    fun k hk ↦ by
      have hk := (ZFSet.mem_sep.mp hk).1
      exact ⟨(hrun k hk).1, (hμ' hk).2.2, (hrun k hk).2.2.1⟩
  refine ⟨T', hT', hT'g, fun i hi x hx h ↦ ?_, fun γ hγ ↦ ?_⟩
  · obtain ⟨h7, h8, h9⟩ := (hT'm i hi x hx).mp h
    refine (hTm i hi x hx).mpr ⟨h7, h8, hWz i x fun hiv ↦ ?_⟩
    obtain ⟨k, hk, h10, h11⟩ := h9 hiv
    have hk := (ZFSet.mem_sep.mp hk).1
    obtain ⟨-, -, -, -, b, hb, y, hy, hkW, hyυ, hin⟩ := hrun k hk
    have h12 := S.closed_le hi (apply_mem_codomain hμf hk) (hμ' hk).1 (apply_mem_codomain hυ hk) hx
      h10
    refine ⟨k, hNi.1 hk, b, (mem_tuples.mp hb).1, y, hy, hkW,
      S.closed_le hi (apply_mem_codomain hυ hk) hyυ hy hx h12, fun γ _ hγ ↦ ?_⟩
    rw [((pair_mem_tuple hb).mp hγ).2]
    exact ((inside_iff hX hv (apply_mem_codomain hβ hk) hb).mp hin i hiv).at hx h12 h11
  · obtain ⟨z, hz, ⟨e, he, hze, h7⟩, hγz⟩ := hnR γ hγ
    have hz := (ZFSet.mem_sep.mp hz).1
    refine ⟨z, hz, e, he, hze, fun i hi x hx h _ γ' hγ' hie ↦ ?_, hγz⟩
    have hiv := hwv (ZFSet.pair_mem_prod.mp ((hfw z hz e he hze).1.1 hie)).1
    obtain ⟨k, hk, h10, h11⟩ := ((hT'm i hi x hx).mp h).2.2 hiv
    obtain ⟨hk, hnk⟩ := ZFSet.mem_sep.mp hk
    have hb := apply_mem_codomain hβ hk
    exact (h7 k hk hnk _ hb _ (apply_mem_codomain hμf hk) (pair_apply_mem_of_isFunc hβ hk)
      (pair_apply_mem_of_isFunc hμf hk)
      i hi _ (tuple_apply_mem hb hiv) γ' hγ' ((pair_mem_tuple hb).mpr ⟨hiv, rfl⟩) hie).at hx h10 h11

/-- **One index.** At each index of the submodel some smaller zone is separated from one of the
closed sets. -/
theorem exists_apart (hK : Model V θ K) (hXK : X ∈ K) (hUK : U ∈ K) (hAK : A ∈ K)
    (Z : Heights V K ζ) (hi : i ∈ X) (hiK : i ∈ K) (hT : Good V X U A K ζ T) :
    ∃ T' ∈ powersetIn V (cells V X), Good V X U A K ζ T' ∧ (∀ i ∈ X, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ T' → ZFSet.pair i x ∈ T) ∧ ApartAt V U A i T' := by
  have hX := S.index_mem
  have hKV := hK.elem.1
  obtain ⟨v₀, hv₀, hv₀K, W₀, hW₀, hW₀t, hTm⟩ := hT
  have hv : insert i v₀ ∈ finSubsetsIn V X := by
    obtain ⟨h7, h8⟩ := (mem_finSubsetsIn_iff hX).mp hv₀
    refine (mem_finSubsetsIn_iff hX).mpr ⟨fun x hx ↦ ?_, (h8.insert i).subset fun x hx ↦
      ZFSet.mem_insert_iff.mp hx⟩
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hi, h7 hx]
  set v := insert i v₀
  have hvK : v ⊆ K := fun x hx ↦ by
    rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    exacts [hiK, hv₀K hx]
  have hiv : i ∈ v := ZFSet.mem_insert _ _
  obtain ⟨W, hWV, hW, hWz⟩ := S.exists_extend hK hXK hUK hAK Z hv₀ hv hvK
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hW₀ hW₀t
  obtain ⟨t, ht, htl⟩ := S.exists_limit_track Z hv hWV hW
  have hx := tuple_apply_mem ht hiv
  obtain ⟨z, hz, hxz⟩ := S.avoid i hi _ hx
  obtain ⟨γ, hγ, hγx, hγz⟩ := S.closed i hi z hz _ hx hxz
  obtain ⟨β₀, hβ₀, hβ₀x, hin₀⟩ := S.regular i hi _ hx γ hγ hγx
  obtain ⟨o, ho, hoP⟩ := exists_tuple hX hv (P := fun j β ↦ At U j β (apply t j) ∧
    (j = i → β = β₀)) fun j hj ↦ by
      by_cases hji : j = i
      · subst hji
        exact ⟨β₀, hβ₀, hβ₀x, fun _ ↦ rfl⟩
      · obtain ⟨β, hβ, h⟩ :=
          S.cover j (subset_of_mem_finSubsetsIn hX hv hj) _ (tuple_apply_mem ht hj)
        exact ⟨β, hβ, h, fun h ↦ (hji h).elim⟩
  obtain ⟨N, hN, hNi, β, hβV, hβ, υ, hυV, hυ, hrun⟩ := S.exists_around hK hXK hUK hAK Z hv hvK hWV
    hW htl ho ((within_iff hX hv (fun _ h ↦ h) ht ho).mpr fun j hj ↦ (hoP j hj).1)
  obtain ⟨T', hT', hT'g, hT'm⟩ := S.exists_good hKV Z hv hvK hN hNi (fun _ h ↦ h) hβV hβ hυV hυ
    fun k hk ↦ ⟨(hrun k hk).1, (hrun k hk).2.1, (hrun k hk).2.2.1⟩
  refine ⟨T', hT', hT'g, fun j hj x hx h ↦ ?_, z, hz, fun x hx hxA ↦ ?_⟩
  · obtain ⟨h7, h8, h9⟩ := (hT'm j hj x hx).mp h
    refine (hTm j hj x hx).mpr ⟨h7, h8, hWz j x fun hjv ↦ ?_⟩
    obtain ⟨k, hk, h10, h11⟩ := h9 hjv
    obtain ⟨-, -, -, -, b, hb, y, hy, hkW, hyυ, hin⟩ := hrun k hk
    refine ⟨k, hNi.1 hk, b, (mem_tuples.mp hb).1, y, hy, hkW,
      S.closed_le hj (apply_mem_codomain hυ hk) hyυ hy hx h10, fun γ _ hγ ↦ ?_⟩
    rw [((pair_mem_tuple hb).mp hγ).2]
    exact ((inside_iff hX hv (apply_mem_codomain hβ hk) hb).mp hin j hjv).at hx h10 h11
  · obtain ⟨η, hη, h7, h8⟩ := hin₀ x hx (S.zero i hi x hx) fun h ↦ hγz x hx h hxA
    refine ⟨η, hη, h7, fun y hy h h' ↦ h8 y hy h' ?_⟩
    obtain ⟨k, hk, h10, h11⟩ := ((hT'm i hi y hy).mp h).2.2 hiv
    have h12 := ((inside_iff hX hv (apply_mem_codomain hβ hk) ho).mp (hrun k hk).2.2.2.1 i hiv).at
      hy h10 h11
    rwa [(hoP i hiv).2 rfl] at h12

end Tame

end TopologyByExample.Forcing.SpacePromise
