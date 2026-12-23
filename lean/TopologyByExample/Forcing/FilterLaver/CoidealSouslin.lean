/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealProper
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Laver forcing relative to a family of coideals preserves Souslin trees

Let a dense upward closed subset of a Souslin tree be named. For countably many stems one node of
the tree settles, for each stem, whether a condition with this stem forces the node into the set.
By pure decision a condition with a given stem then forces the node into the set. Applying this
inside a countable elementary submodel, a fusion treats a whole level of the tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias PPointLimit PartitionForcing CreatureTower

variable {V : Set ZFSet.{u}} [TransitiveModel V] {C E F T X Y s t p q r x y z x₀ : ZFSet.{u}}

/-- The node `x` is put into the named set densely below `q`. -/
private def Forces (P : ForcingPoset V) (E x q : ZFSet.{u}) : Prop :=
  ∀ r, P.Le r q → ∃ w, P.Le w r ∧ ZFSet.pair w x ∈ E

private theorem definable_forces (P : ForcingPoset V) (hE : E ∈ V) :
    Definable2 V (Forces P E) := by
  have hP := P.P_mem
  have hle := definable_le P
  have h : Definable2 V (fun x q ↦ ∀ r ∈ P.P, P.Le r q →
      ∃ w ∈ P.P, P.Le w r ∧ ZFSet.pair w x ∈ E) := by zfdef [hle]
  exact h.of_iff fun ρ _ ↦ ⟨fun h r hr ↦ let ⟨w, _, hw⟩ := h r hr.mem_left hr
    ⟨w, hw⟩, fun h r _ hr ↦ let ⟨w, hw⟩ := h r hr
      ⟨w, hw.1.mem_left, hw⟩⟩

variable (hC : Family V C)

private theorem hereditary_forces : Hereditary V C fun t F ↦
    Forces (poset hC) E x (ZFSet.pair t F) :=
  fun _ ht _ _ hF hG hGF h r hr ↦ h r (hr.trans (hF.thin_le hC ht hG hGF))

private theorem joinable_forces : Joinable V C fun t F ↦
    Forces (poset hC) E x (ZFSet.pair t F) := by
  intro s hs F hF h r hr
  obtain ⟨t, ht, X, hX, rfl, hst, hXF⟩ := of_le hC hr
  rcases hst.eq_or_first hs ht with rfl | ⟨k, hk, hkF, hkt⟩
  · obtain ⟨k, hk, hkX, -⟩ := hX.exists_large hC hs ZFSet.omega_zero
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨w, hw, hwE⟩ := h k (hXF s hs (fun _ h ↦ h) hkX) _
      (hF.thin_le hC hsk hX (hXF.mono (subset_snoc _ _)))
    exact ⟨w, hw.trans (hX.le hC hs hX hsk (.step .refl hs hk hkX) .refl), hwE⟩
  · exact h k hkF _ (hF.le hC (snoc_mem_finSeqs hs hk) hX ht
      (hst.of_le (subset_snoc _ _) hkt) hXF)

/-- Some node above a given one is forced into the named set by a condition with the same stem. -/
private theorem exists_pure_node (hT : T ∈ V) (hTS : IsBinarySouslinTreeIn V T)
    (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega)
    (hpF : (poset hC).Le (ZFSet.pair s F) p) (hE : Marks (poset hC) p T E) (hx : x₀ ∈ T) :
    ∃ x ∈ T, x₀ ⊆ x ∧ ∃ G, Body V C G ∧ Thin s G F ∧
      Forces (poset hC) E x (ZFSet.pair s G) := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have hFV := hF.mem
  have hfo := definable_forces (poset hC) hE.mem
  have hth := definable_thin (N := V)
  obtain ⟨x, hxT, hxx, hset⟩ := hTS.exists_settling hT hFS isCountableIn_finSeqs_omega
    (P := fun t x ↦ ∃ G ∈ bodies V C, Thin t G F ∧ Forces (poset hC) E x (ZFSet.pair t G))
    (by zfdef [hfo, hth]) (fun t _ y _ z hz hyz ⟨G, hG, hGF, h⟩ ↦ ⟨G, hG, hGF, fun r hr ↦
      let ⟨w, hw, hwE⟩ := h r hr
      ⟨w, hw, hE.up _ _ _ hz hwE hyz⟩⟩) hx
  refine ⟨x, hxT, hxx, ?_⟩
  have hxV := trans hT hxT
  rcases hF.pure_decision hC (Q := fun t F ↦ Forces (poset hC) E x (ZFSet.pair t F))
    (by zfdef [hfo]) (hereditary_forces hC) (joinable_forces hC) hs with h | ⟨G, hG, hGF, h⟩
  · exact h
  obtain ⟨r, hr, y, hy, hxy, hrE⟩ := hE.dense _ ((hF.thin_le hC hs hG hGF).trans hpF) x hxT
  obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hr
  have hXF := hXG.trans (hGF.mono hst.1)
  rcases hset t ht with ⟨Y, hY, hYF, hf⟩ | hno
  · exact (h t ht hst Y (mem_bodies.mp hY) hYF hf).elim
  · exact (hno y hy hxy ⟨X, mem_bodies.mpr hX, hXF, fun r hr ↦
      ⟨r, .refl hr.mem_left, hE.down _ _ _ hrE hr⟩⟩).elim

/-- Below each condition, a named dense upward closed set can be decided on a whole level. -/
private theorem exists_bounded (M : CTM.{u}) (hC : Family M.carrier C) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks (poset hC) p T E)
    (hp : p ∈ (poset hC).P) :
    ∃ q, (poset hC).Le q p ∧ ∃ γ ∈ aleph1In M.carrier, Bounded (poset hC) T E q γ := by
  let P := poset hC
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hB : bodies M.carrier C ∈ M.carrier := bodies_mem hC.mem
  have hEV := hE.mem
  have h1V := aleph1In_mem (M := M.carrier)
  have hfo := definable_forces P hEV
  have hth := definable_thin (N := M.carrier)
  obtain ⟨L, hL, hnodes⟩ := exists_nodeList M hT hTS
  have hgood : Definable3 M.carrier (fun x t X ↦ ∃ Y ∈ bodies M.carrier C, Thin t Y X ∧
      Forces P E x (ZFSet.pair t Y)) := by zfdef [hfo, hth]
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := M.carrier)
    (domains := [bodies M.carrier C, finSeqs ZFSet.omega])
    h1V (by simp [hB, hF]) (R := fun ν ↦ ∀ x ∈ T, ν 0 ⊆ dom x →
      ∃ Y ∈ bodies M.carrier C, Thin (ν 2) Y (ν 1) ∧ Forces P E x (ZFSet.pair (ν 2) Y))
    (DefinablePred.ball' (.const hT) (DefinablePred.imp (by zfdef)
      (hgood.app (.var 0) (.var 3) (.var 2))))
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := M.carrier)
    (domains := [bodies M.carrier C, finSeqs ZFSet.omega, T])
    hB (by simp [hB, hF, hT]) (R := fun ν ↦ Thin (ν 2) (ν 0) (ν 1) ∧
      Forces P E (ν 3) (ZFSet.pair (ν 2) (ν 0)))
    (by zfdef [hfo, hth])
  obtain ⟨θ, K, hm, hK⟩ := exists_model (V := M.carrier)
    (xs := [finSeqs ZFSet.omega, L, T₁, T₂, p]) (by simp [hF, hL, h₁, h₂, trans P.P_mem hp])
  have hsK : finSeqs ZFSet.omega ⊆ K := elemSubmodel_countable_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 (hK _ (by simp)) isCountableIn_finSeqs_omega
  obtain ⟨δ, e, hLe⟩ := hnodes θ K hm (hK L (by simp))
  have he := hLe.mem
  obtain ⟨s, hs, A, hA, rfl⟩ := (mem_poset hC).mp hp
  obtain ⟨-, hAK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2
    (hK (ZFSet.pair s A) (by simp))
  let R (n t X : ZFSet.{u}) := ∀ x ∈ T, ZFSet.pair n x ∈ e → Forces P E x (ZFSet.pair t X)
  have hR : Definable3 M.carrier R := by unfold R; zfdef [hfo]
  obtain ⟨G, hG, hGA, hall⟩ := hA.fusion_model hC hm.elem.1 hsK hs hAK hR
    (fun n t ht X Y hX hY hYX h x hx hn ↦ hereditary_forces hC t ht X Y hX hY hYX (h x hx hn))
    fun n t ht htK hst X hXK hX hXA ↦ by
      have hXV := hX.mem
      have htV : t ∈ M.carrier := trans hF ht
      obtain ⟨γ, hγK, hγ⟩ := hm.pick (hT₁ θ K hm (hK _ (by simp)) [X, t]
        (.cons ⟨hXK, mem_bodies.mpr hX⟩ (.cons ⟨htK, ht⟩ .nil))) (by
          obtain ⟨γ, hγ, hall⟩ := hTS.exists_level hT
            (P := fun x ↦ ∃ Y ∈ bodies M.carrier C, Thin t Y X ∧ Forces P E x (ZFSet.pair t Y))
            (hgood.app (.var 0) (.const htV) (.const hXV))
            (fun y _ z hz hyz ⟨Y, hY, hYX, hf⟩ ↦ ⟨Y, hY, hYX, fun r hr ↦
              let ⟨w, hw, hwE⟩ := hf r hr
              ⟨w, hw, hE.up _ _ _ hz hwE hyz⟩⟩) fun x hx ↦ by
              obtain ⟨y, hy, hxy, Y, hY, h⟩ := exists_pure_node hC hT hTS hX ht
                (hA.le hC hs hX ht hst hXA) hE hx
              exact ⟨y, hy, hxy, Y, mem_bodies.mpr hY, h⟩
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, hall⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haK, haT, hae, hγa⟩ := hLe.low γ hγK hγ1 n
      obtain ⟨Y, hYK, hY⟩ := hm.pick (hT₂ θ K hm (hK _ (by simp)) [X, t, a]
        (.cons ⟨hXK, mem_bodies.mpr hX⟩ (.cons ⟨htK, ht⟩ (.cons ⟨haK, haT⟩ .nil)))) (by
          obtain ⟨Y, hY, h'⟩ := hγ a haT hγa
          exact ⟨Y, ZFSet.mem_sep.mpr ⟨hY, h'⟩⟩)
      obtain ⟨hYB, hYX, hf⟩ := ZFSet.mem_sep.mp hY
      refine ⟨Y, hYK, mem_bodies.mp hYB, hYX, fun x hx hn r hr ↦ ?_⟩
      obtain ⟨w, hw, hwE⟩ := hf r hr
      exact ⟨w, hw, hE.up _ _ _ hx hwE (apply_eq_of_mem (isFunction_of_isFunc hLe.func) hn ▸ hae)⟩
  refine ⟨_, hA.thin_le hC hs hG hGA, δ, hLe.level, hLe.bounded hE fun n r hr ↦ ?_⟩
  obtain ⟨t, -, X, -, hXr, -, -, hXR⟩ := hall n r hr
  have hn := zfNat_mem_omega.{u} n
  obtain ⟨w, hw, hwE⟩ := hXR _ (apply_mem_codomain hLe.func hn) (pair_apply_mem
    (isFunction_of_isFunc hLe.func) ((dom_eq_of_isFunc hLe.func).symm ▸ hn)) _ (.refl hXr.mem_left)
  exact ⟨w, hw.trans hXr, hwE⟩

/-- **Souslin trees remain Souslin after Laver forcing relative to a family of selective
coideals.** -/
theorem poset_preserves_souslin (M : CTM.{u}) (hC : Family M.carrier C) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric (poset hC) G) :
    IsBinarySouslinTreeIn (M.extend (poset hC) hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ (poset_isProper hC) hG)
    fun _ _ hE hp ↦ exists_bounded M hC hT hTS hE hp

end TopologyByExample.Forcing.CoidealTree
