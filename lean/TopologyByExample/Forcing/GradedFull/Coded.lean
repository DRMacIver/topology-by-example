/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.SmallCode
public import TopologyByExample.Forcing.GradedFull.SmallMaster
public import TopologyByExample.Forcing.ProperModels.TreeIterand
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# The poset of codes for small conditions

The poset of codes of small conditions is totally proper, satisfies the isomorphism condition and
destroys all Souslin trees. A submodel which contains this poset contains the set of nodes and
decodes its elements. So these properties follow from the fusion for small conditions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionForcing.SmallTrees

open TransitiveModel PPointLimit ProperIteration TreePoset RowHitting

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {θ K K₁ K₂ h x y z D E E' p : ZFSet.{u}}

/-! ### Decoding in submodels -/

/-- Small sets belong to the structures of the submodels. -/
private theorem hered_of_small (hK : Model V θ K) (hx : x ∈ Small V) : x ∈ heredCardLtIn V θ := by
  obtain ⟨e, he, hei⟩ := small_size hx
  exact (mem_heredCardLtIn hK.mem hK.regular.1).mpr ⟨trans small_mem hx, _, hK.large, e, he, hei⟩

/-- The sets which witness a code can be found in the structures of the submodels. -/
private theorem Codes.hered (hK : Model V θ K) (h : Codes V E x) :
    ∃ t ∈ heredCardLtIn V θ, ∃ e ∈ heredCardLtIn V θ, Body (aleph1In V) E x t e := by
  have h1 := ordinal_mem_heredCardLtIn hK.mem hK.regular.1 hK.large
  obtain ⟨t, ht, e, he, h | h⟩ := h
  · have h0 := empty_mem_heredCardLtIn hK.mem hK.regular.1 hK.omega
    exact ⟨∅, h0, ∅, h0, .inl h⟩
  · have htc : tc t ⊆ t := tc_subset_of_isTransitive (fun _ h ↦ h) fun y hy z hz ↦ h.2.2.1 y hy z hz
    have hi : HasInjectionIn V (tc t) (aleph1In V) := hasInjectionIn_trans (tc_mem ht) ht
      aleph1In_mem (hasInjectionIn_of_subset (tc_mem ht) htc) ⟨e, he, h.2.2.2.1⟩
    have htH := (mem_heredCardLtIn hK.mem hK.regular.1).mpr ⟨ht, _, hK.large, hi⟩
    exact ⟨t, htH, e, subset_mem_heredCardLtIn_of_mem hK.mem hK.regular.1 he
      (prod_mem_heredCardLtIn hK.mem hK.regular hK.omega htH h1) h.2.2.2.1.1.1, .inr h⟩

variable (V) in
/-- The small conditions with codes in `D`. -/
def hat (D : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun x ↦ ∃ E ∈ D, Codes V E x) (conds' V)

/-- The defining property of `hat`. -/
theorem mem_hat (hD : D ⊆ codeConds V) : x ∈ hat V D ↔ ∃ E ∈ D, Codes V E x := by
  rw [hat, ZFSet.mem_sep]
  refine ⟨fun h ↦ h.2, fun ⟨E, hE, h⟩ ↦ ⟨?_, E, hE, h⟩⟩
  obtain ⟨-, -, y, hy, h'⟩ := mem_codeConds.mp (hD hE)
  exact h.unique h' ▸ hy

/-- The statement that `x` has a code in `D`, over the structure of a submodel. -/
private def HatIn (T : Set ZFSet.{u}) (x D w : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, ∃ e ∈ T, ∃ E ∈ D, Body w E x t e

private theorem pureFormula_hatIn (x D w : ℕ) : PureFormula fun (T : Set ZFSet.{u}) ρ ↦
    HatIn T (ρ x) (ρ D) (ρ w) :=
  (PureFormula.ex (PureFormula.ex (PureDelta0.bex (D + 2)
    (pureDelta0_body (w + 3) 0 (x + 3) 2 1)).toPureFormula)).of_iff fun _ _ _ _ ↦ Iff.rfl

private theorem hatIn_iff (hK : Model V θ K) (hD : D ⊆ codeConds V) :
    x ∈ hat V D ↔ HatIn {z | z ∈ heredCardLtIn V θ} x D (aleph1In V) := by
  have hH := heredCardLtIn_mem (M := V) hK.mem
  rw [mem_hat hD]
  constructor
  · rintro ⟨E, hE, h⟩
    obtain ⟨t, ht, e, he, h⟩ := h.hered hK
    exact ⟨t, ht, e, he, E, hE, h⟩
  · rintro ⟨t, ht, e, he, E, hE, h⟩
    exact ⟨E, hE, t, trans hH ht, e, trans hH he, h⟩

private theorem hat_hered (hK : Model V θ K) (hDK : D ∈ K) (hD : D ⊆ codeConds V) :
    hat V D ∈ heredCardLtIn V θ := by
  have hDV := hK.trans hDK
  have hcd := definable_codes (V := V)
  have hc := conds'_mem (V := V)
  have hV : hat V D ∈ V := sep_mem_of_definable (by zfdef [hcd]) hc
  refine mem_heredCardLtIn_of_subset hK.mem hK.regular hK.omega hV (fun x hx ↦
    hered_of_small hK (ZFSet.mem_inter.mp (ZFSet.sep_subset hx)).2) ?_
  obtain ⟨-, κ, hκ, hi⟩ := (mem_heredCardLtIn hK.mem hK.regular.1).mp (hK.hered hDK)
  have hκV := trans hK.mem hκ
  refine ⟨κ, hκ, hasInjectionIn_trans hV hDV hκV ?_ (hasInjectionIn_trans hDV (tc_mem hDV) hκV
    (hasInjectionIn_of_subset hDV (subset_tc _)) hi)⟩
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable (P := fun x E ↦ Codes V E x) hV hDV
    ((hcd.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl) fun x hx ↦ (mem_hat hD).mp hx
  refine ⟨F, hF, hFf, fun x hx y hy c _ h h' ↦ ?_⟩
  have hn := isFunction_of_isFunc hFf
  have h₁ := hFs x hx
  have h₂ := hFs y hy
  rw [apply_eq_of_mem hn h] at h₁
  rw [apply_eq_of_mem hn h'] at h₂
  exact h₁.unique h₂

private theorem trans_hered (hK : Model V θ K) : IsTransitiveClass {z | z ∈ heredCardLtIn V θ} :=
  fun _ _ hu hv ↦ heredCardLtIn_isTransitive hK.mem hK.regular.1 _ hu hv

private theorem env_mem (hK : Model V θ K) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ K) (hx : x ∈ K)
    (i : ℕ) : envOfList l i ∈ K := by
  unfold envOfList
  by_cases hj : i < l.length
  · simp only [List.getD, hj, getElem?_pos, Option.getD_some, hl _ (List.getElem_mem hj)]
  simpa only [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hj), Option.getD_none]
    using elemSubmodel_empty_mem hK.mem hK.regular hK.omega hK.elem.2.2 ⟨x, hx⟩

/-- The submodel is closed under decoding. -/
theorem hat_mem (hK : Model V θ K) (hDK : D ∈ K) (hD : D ⊆ codeConds V) : hat V D ∈ K := by
  obtain ⟨φ, hφ⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (pureFormula_hatIn.{u} 0 2 3))
  have hT := trans_hered hK
  have hl := env_mem hK (l := [D, aleph1In V]) (by simp [hDK, hK.aleph1 hDK]) hDK
  have hhat := hat_hered hK hDK hD
  refine elemSubmodel_mem_of_unique_def hK.elem.2.2 (φ := φ) hl hhat fun x hx ↦ ?_
  rw [hφ _ hT _ fun i ↦ by
    cases i with
    | zero => exact hx
    | succ i => exact hK.hered (hl i)]
  change (∀ y ∈ heredCardLtIn V θ, y ∈ x ↔ HatIn _ y D (aleph1In V)) ↔ _
  constructor
  · intro h
    refine ZFSet.ext fun y ↦ ⟨fun hy ↦ ?_, fun hy ↦ ?_⟩
    · exact (hatIn_iff hK hD).mpr ((h y (hT hx hy)).mp hy)
    · exact (h y (hT hhat hy)).mpr ((hatIn_iff hK hD).mp hy)
  · rintro rfl y _
    exact hatIn_iff hK hD

/-- A condition of the submodel with a code in `D` has a code in `D` in the submodel. -/
theorem exists_code_model (hK : Model V θ K) (hDK : D ∈ K) (hD : D ⊆ codeConds V) (hxK : x ∈ K)
    (hx : x ∈ hat V D) : ∃ E ∈ D, E ∈ K ∧ Codes V E x := by
  obtain ⟨φ, hφ⟩ := (PureDelta0.mem 0 2).toPureFormula.and (PureFormula.ex (PureFormula.ex
    (pureDelta0_body.{u} 5 2 3 1 0).toPureFormula))
  have hT := trans_hered hK
  have hl := env_mem hK (l := [x, D, aleph1In V]) (by simp [hxK, hDK, hK.aleph1 hDK]) hDK
  have he {E} (hE : E ∈ heredCardLtIn V θ) := hφ _ hT (envCons E (envOfList [x, D, aleph1In V]))
    fun i ↦ by
      cases i with
      | zero => exact hE
      | succ i => exact hK.hered (hl i)
  obtain ⟨E, hE, h⟩ := (mem_hat hD).mp hx
  have hEH := hT (hK.hered hDK) hE
  obtain ⟨E, hEK, hr⟩ := elemSubmodel_witness hK.elem.2.2 hl (φ := φ)
    ⟨E, hEH, (he hEH).mpr ⟨hE, h.hered hK⟩⟩
  obtain ⟨hE, t, ht, e, he', h⟩ := (he (hK.hered hEK)).mp hr
  have hH := heredCardLtIn_mem (M := V) hK.mem
  exact ⟨E, hE, hEK, t, trans hH ht, e, trans hH he', h⟩

/-! ### Isomorphisms -/

section Iso

variable (H : IsoPair V θ K₁ K₂ h)
include H

/-- The isomorphism commutes with decoding. -/
theorem map_hat (hDK : D ∈ K₁) (hD : D ⊆ codeConds V) (hD' : apply h D ⊆ codeConds V) :
    apply h (hat V D) = hat V (apply h D) := by
  have hhK := hat_mem H.model₁ hDK hD
  refine eq_of_model H.model₂ (H.image hhK) (hat_mem H.model₂ (H.image hDK) hD') fun y hy ↦ ?_
  obtain ⟨x, hx, rfl⟩ := H.preimage hy
  rw [← H.mem_iff hx hhK, hatIn_iff H.model₁ hD, hatIn_iff H.model₂ hD']
  obtain ⟨φ, hφ⟩ := pureFormula_hatIn.{u} 0 1 2
  have h1 := H.model₁.aleph1 hx
  let ρ : ℕ → ZFSet.{u} := fun | 0 => x | 1 => D | _ => aleph1In V
  have hρ (i) : ρ i ∈ K₁ := by rcases i with _ | _ | _ <;> assumption
  have h₁ := hφ _ H.trans_hered ρ fun i ↦ H.left.2.2.1 (hρ i)
  have h₂ := hφ _ H.trans_hered _ fun i ↦ H.right.2.2.1 (H.image (hρ i))
  refine h₁.symm.trans (((H.left.2.2.2 φ ρ hρ).symm.trans ((H.iso.realize_iff φ ρ hρ).trans
    (H.right.2.2.2 φ _ fun i ↦ H.image (hρ i)))).trans (h₂.trans ?_))
  change HatIn _ (apply h x) (apply h D) (apply h (aleph1In V)) ↔ _
  rw [map_aleph1 H hx]

variable (hP : codeConds V ∈ K₁) (hh : apply h (codeConds V) = codeConds V)
include hP hh

/-- The image of a code of a condition is a code of the image. -/
theorem map_codes (hE : E ∈ codeConds V) (hEK : E ∈ K₁) (hx : Codes V E x) :
    x ∈ K₁ ∧ apply h E ∈ codeConds V ∧ Codes V (apply h E) (apply h x) := by
  have hE' : apply h E ∈ codeConds V := by
    have := (H.mem_iff hEK hP).mp hE
    rwa [hh] at this
  have hsf : Set.Finite {z | z ∈ ({E} : ZFSet.{u})} := by simp
  have hsK : ({E} : ZFSet.{u}) ∈ K₁ := H.model₁.finite_mem hEK hsf (by simpa using hEK)
  have hsV := H.model₁.trans hsK
  have hsub : ({E} : ZFSet.{u}) ⊆ codeConds V := fun z hz ↦ ZFSet.mem_singleton.mp hz ▸ hE
  have him {z} : z ∈ apply h {E} ↔ z = apply h E := by
    rw [H.mem_image hsK (isCountableIn_of_isFiniteIn hsV (CohenSymmetry.finite_in hsV hsf))]
    simp [eq_comm]
  have hsub' : apply h {E} ⊆ codeConds V := fun z hz ↦ him.mp hz ▸ hE'
  have hhK := hat_mem H.model₁ hsK hsub
  have hxh : x ∈ hat V {E} := (mem_hat hsub).mpr ⟨E, ZFSet.mem_singleton.mpr rfl, hx⟩
  obtain ⟨y, hyK, hy₁⟩ := H.model₁.pick hhK ⟨x, hxh⟩
  obtain ⟨_, he, hy₂⟩ := (mem_hat hsub).mp hy₁
  obtain rfl := hx.unique (ZFSet.mem_singleton.mp he ▸ hy₂)
  have hm := (H.mem_iff hyK hhK).mp hxh
  rw [map_hat H hsK hsub hsub'] at hm
  obtain ⟨_, he, hy⟩ := (mem_hat hsub').mp hm
  exact ⟨hyK, hE', him.mp he ▸ hy⟩

end Iso

/-- All small conditions have codes. -/
theorem hat_codeConds : hat V (codeConds V) = conds' V := by
  refine ZFSet.ext fun x ↦ ⟨fun h ↦ ZFSet.sep_subset h, fun hx ↦ ?_⟩
  obtain ⟨E, hE, hEb, h⟩ := exists_code_cond hx
  exact (mem_hat fun _ h ↦ h).mpr ⟨E, mem_codeConds.mpr ⟨hE, hEb, x, hx, h⟩, h⟩

/-- The nodes are the elements of the members of the promises of the small conditions. -/
private theorem mem_nodes_iff' {c : ZFSet.{u}} : c ∈ nodes V ↔ ∃ p ∈ conds' V, ∃ a F,
    p = ZFSet.pair a F ∧ ∃ Z ∈ F, ∃ z ∈ Z, ∃ β s, z = ZFSet.pair β s ∧ c ∈ s := by
  constructor
  · intro hc
    obtain ⟨p, hp, a, F, rfl, Z, hZ, z, hz, β, s, rfl, hcs⟩ := mem_nodes_iff.mp hc
    obtain ⟨T, hT, x, hx, rfl⟩ := mem_nodes.mp hc
    have hz : ZFSet.pair (dom x) {ZFSet.pair T x} ∈ single V T :=
      (mem_single hT).mpr ⟨x, hx, rfl, rfl⟩
    have hp := insert_promise one_mem_conds (single_mem hT) ⟨_, hz⟩ omega_mem_aleph1In
      fun _ _ _ _ _ _ _ _ _ he ↦ (ZFSet.notMem_empty _ he).elim
    refine ⟨_, pair_mem_conds'.mpr ⟨hp, fun Z hZ ↦ ?_⟩, _, _, rfl, _, ZFSet.mem_insert _ _, _, hz,
      _, _, rfl, ZFSet.mem_singleton.mpr rfl⟩
    obtain rfl := (ZFSet.mem_insert_iff.mp hZ).resolve_right (ZFSet.notMem_empty _)
    -- the promise `single V T` is small
    have hsV := (mem_proms.mp (single_mem hT)).1
    have hTV := (mem_trees.mp hT).1
    have ho := isOrdinal_aleph2In (M := V)
    obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable
      (P := fun z x ↦ ∃ c ∈ V, c = ZFSet.pair T x ∧ ∃ s ∈ V, (∀ d ∈ s, d = c) ∧ c ∈ s ∧
        z = ZFSet.pair (dom x) s) hsV hTV (by zfdef) (fun z hz ↦ by
        obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp ((mem_proms.mp (single_mem hT)).2.1 hz)
        obtain ⟨x, hx, rfl, rfl⟩ := (mem_single hT).mp hz
        exact ⟨x, hx, _, pair_mem hTV (trans hTV hx), rfl, _, trans fins_mem hs,
          fun d hd ↦ ZFSet.mem_singleton.mp hd, ZFSet.mem_singleton.mpr rfl, rfl⟩)
    refine small_of_subset hsV (fun z hz ↦ ?_) (hasInjectionIn_trans hsV hTV aleph1In_mem
      ⟨F, hF, hFf, fun z hz z' hz' c _ h h' ↦ ?_⟩ (tree_size hT))
    · obtain ⟨β, hβ, s, hs, rfl⟩ := ZFSet.mem_prod.mp ((mem_proms.mp (single_mem hT)).2.1 hz)
      have hsf := (mem_fins.mp hs)
      have hsV := trans fins_mem hs
      exact small_pair (ordinal_mem_heredCardLtIn aleph2In_mem isCardinalIn_aleph2In
        (ho.isTransitive _ aleph1In_mem_aleph2In hβ)) (small_of_countable hsV
          (fun c hc ↦ node_small (hsf.1 hc))
          (isCountableIn_of_isFiniteIn hsV (CohenSymmetry.finite_in hsV hsf.2)))
    · have hn := isFunction_of_isFunc hFf
      have h₁ := hFs z hz
      have h₂ := hFs z' hz'
      rw [apply_eq_of_mem hn h] at h₁
      rw [apply_eq_of_mem hn h'] at h₂
      obtain ⟨_, -, rfl, s, -, hs, hcs, rfl⟩ := h₁
      obtain ⟨_, -, rfl, s', -, hs', hcs', rfl⟩ := h₂
      have : s = s' := ZFSet.ext fun d ↦ ⟨fun hd ↦ hs d hd ▸ hcs', fun hd ↦ hs' d hd ▸ hcs⟩
      rw [this]
  · rintro ⟨p, hp, h⟩
    exact mem_nodes_iff.mpr ⟨p, (ZFSet.mem_inter.mp hp).1, h⟩

/-- A submodel containing the poset contains the set of nodes. -/
theorem nodes_mem_model (hK : Model V θ K) (hP : codeConds V ∈ K) : nodes V ∈ K := by
  have hP' : conds' V ∈ K := hat_codeConds (V := V) ▸ hat_mem hK hP fun _ h ↦ h
  let U (x : ZFSet.{u}) := ZFSet.sUnion x
  have hU {x} (hx : x ∈ K) : U x ∈ K := hK.sUnion_mem hx
  have hm := hK.sep (hU (hU (hU (hU (hU (hU (hU hP'))))))) (P := (· ∈ nodes V))
    (pureDelta0_nodes 0 1) [conds' V] (by simpa using hP') fun _ _ ↦ mem_nodes_iff'.symm
  convert hm using 1
  ext c
  rw [ZFSet.mem_sep]
  refine ⟨fun h ↦ ⟨?_, h⟩, fun h ↦ h.2⟩
  obtain ⟨p, hp, a, F, rfl, Z, hF, z, hz, β, s, rfl, hc⟩ := mem_nodes_iff'.mp h
  have hr (a b : ZFSet.{u}) : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by
    rw [ZFSet.pair]; exact ZFSet.mem_pair.mpr (.inr rfl)
  have h2 (a b : ZFSet.{u}) : b ∈ ({a, b} : ZFSet.{u}) := ZFSet.mem_pair.mpr (.inr rfl)
  exact ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_,
    ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_,
      ZFSet.mem_sUnion.mpr ⟨_, hp, hr _ _⟩, h2 _ _⟩, hF⟩, hz⟩, hr _ _⟩, h2 _ _⟩, hc⟩

/-- An isomorphism which fixes the poset fixes the set of nodes. -/
theorem map_nodes (H : IsoPair V θ K₁ K₂ h) (hP : codeConds V ∈ K₁)
    (hh : apply h (codeConds V) = codeConds V) : apply h (nodes V) = nodes V := by
  have hP' : conds' V ∈ K₁ := hat_codeConds (V := V) ▸ hat_mem H.model₁ hP fun _ h ↦ h
  have hh' : apply h (conds' V) = conds' V := by
    have := map_hat H hP (fun _ h ↦ h) (hh.symm ▸ fun _ h ↦ h)
    rwa [hh, hat_codeConds] at this
  have hn := nodes_mem_model H.model₁ hP
  refine eq_of_model H.model₂ (H.image hn) (nodes_mem_model H.model₂ (hh ▸ H.image hP))
    fun y hy ↦ ?_
  obtain ⟨x, hx, rfl⟩ := H.preimage hy
  rw [← H.mem_iff hx hn, mem_nodes_iff', mem_nodes_iff']
  have ht := H.transfer_list (pureDelta0_nodes 0 1) [x, conds' V] (by simp [hx, hP']) hx
  simp only [List.map_cons, List.map_nil, hh'] at ht
  exact ht

/-! ### Genericity -/

/-- **Total properness together with the isomorphism condition**, for codes. -/
theorem exists_coded_master (H : IsoPair V θ K₁ K₂ h) (hP : codeConds V ∈ K₁)
    (hh : apply h (codeConds V) = codeConds V) (hE : E ∈ codeConds V) (hEK : E ∈ K₁) :
    ∃ q, (codedPoset V).Le q E ∧ ∀ D ∈ K₁, D ⊆ codeConds V → (codedPoset V).IsDense D →
      ∃ p ∈ D, p ∈ K₁ ∧ (codedPoset V).Le q p ∧ (codedPoset V).Le q (apply h p) := by
  obtain ⟨-, -, x, hx, hEx⟩ := mem_codeConds.mp hE
  obtain ⟨hxK, -, -⟩ := map_codes H hP hh hE hEK hEx
  obtain ⟨r, h0, hr, hD, q, hq⟩ := exists_master H (nodes_mem_model H.model₁ hP)
    (map_nodes H hP hh) hx hxK
  obtain ⟨q', hq'V, hq'b, hq'⟩ := exists_code_cond (hq 0).1.mem_left
  have hq'm : q' ∈ codeConds V := mem_codeConds.mpr ⟨hq'V, hq'b, q, (hq 0).1.mem_left, hq'⟩
  refine ⟨q', (coded_le_iff hq'm hE hq' hEx).mpr (h0 ▸ (hq 0).1), fun D hDK hDs hd ↦ ?_⟩
  obtain ⟨n, hn⟩ := hD _ (hat_mem H.model₁ hDK hDs) ZFSet.sep_subset fun y hy ↦ by
    obtain ⟨Y, hY, hYb, hYy⟩ := exists_code_cond hy
    have hYm : Y ∈ codeConds V := mem_codeConds.mpr ⟨hY, hYb, y, hy, hYy⟩
    obtain ⟨Z, hZ, hZY⟩ := hd Y hYm
    obtain ⟨-, -, z, -, hZz⟩ := mem_codeConds.mp (hDs hZ)
    exact ⟨z, (mem_hat hDs).mpr ⟨Z, hZ, hZz⟩, (coded_le_iff (hDs hZ) hYm hZz hYy).mp hZY⟩
  obtain ⟨p, hpD, hpK, hpr⟩ := exists_code_model H.model₁ hDK hDs (hr n).1 hn
  obtain ⟨-, hp', hpr'⟩ := map_codes H hP hh (hDs hpD) hpK hpr
  exact ⟨p, hpD, hpK, (coded_le_iff hq'm (hDs hpD) hq' hpr).mpr (hq n).1,
    (coded_le_iff hq'm hp' hq' hpr').mpr (hq n).2⟩

/-- **The poset of codes satisfies the isomorphism condition.** -/
theorem isPicIn_codedPoset : IsPicIn V (codedPoset V) := by
  intro θ K₁ K₂ h H _ hP hL hhP hhL p hp hpK
  obtain ⟨q, hqp, hq⟩ := exists_coded_master H hP hhP hp hpK
  let F : Set ZFSet.{u} :=
    {p | (codedPoset V).Le q p ∧ (codedPoset V).Le q (apply h p)}
  have hF (D) (hDK : D ∈ K₁) (hs : D ⊆ (codedPoset V).P) (hd : (codedPoset V).IsDense D) :
      ∃ p ∈ F, p ∈ D ∧ p ∈ K₁ := by
    obtain ⟨p, hpD, hpK, h⟩ := hq D hDK hs hd
    exact ⟨p, h, hpD, hpK⟩
  exact ⟨q, hqp, generic_of_filter hqp.mem_left hF fun _ h ↦ h.1,
    moves_of_filter H hP hL hhL hF (fun _ h ↦ h.1) fun _ h ↦ h.2⟩

/-- **The poset of codes is totally proper.** -/
theorem totallyProper_codedPoset : TotallyProper V (codedPoset V) := by
  intro θ hθ hr h1 _ N hN hP _ T hT hTN
  obtain ⟨i, I, hI⟩ := IsoPair.refl hθ hr h1 hN
  obtain ⟨q, hqp, hq⟩ := exists_coded_master I hP (hI _ hP) hT hTN
  refine ⟨q, hqp, fun D hDN hs hd ↦ ?_⟩
  obtain ⟨p, hpD, hpN, hqp, -⟩ := hq D hDN hs hd
  exact ⟨p, hpD, hpN, hqp⟩

end TopologyByExample.Forcing.PartitionForcing.SmallTrees
