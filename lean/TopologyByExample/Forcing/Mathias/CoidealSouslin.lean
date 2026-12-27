/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.CoidealProper
public import TopologyByExample.Forcing.PartitionForcing.SouslinIterate
import TopologyByExample.Forcing.Mathias.SouslinChain

/-!
# Mathias forcing relative to a selective coideal preserves Souslin trees

For a named dense upward closed subset of a Souslin tree, a fusion all of whose steps are made at
one node of the tree gives a condition which forces a node into the set. Applying this inside a
countable elementary submodel, a second fusion treats a whole level of the tree.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel PPointLimit PartitionForcing

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {H E T s t A B X Y f p q r x y z x₀ : ZFSet.{u}}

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

/-- Either `t, X` puts `x` into the named set, or no smaller infinite part puts a node above `x`
into it. -/
private def Settled (H T E x t X : ZFSet.{u}) : Prop :=
  ZFSet.pair (code t X) x ∈ E ∨ ∀ z ∈ T, x ⊆ z → ∀ Y ∈ H, Y ⊆ X → ZFSet.pair (code t Y) z ∉ E

private theorem definable_settled (hH : H ∈ V) (hT : T ∈ V) (hE : E ∈ V) :
    Definable3 V (Settled H T E) := by
  have h0 : Definable3 V (fun t X x ↦ ZFSet.pair (code t X) x ∈ E) :=
    DefinablePred.mem' (.pair (dt_code (.var 0) (.var 1)) (.var 2)) (.const hE)
  unfold Settled
  zfdef [h0]

/-- One step of the fusion on pairs of an index and an infinite part. -/
private def PStep (S H T E s A p x q : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega.{u}, ∀ X ∈ S, p = ZFSet.pair n X → ∃ Y ∈ S, q = ZFSet.pair (insert n n) Y ∧
    HStep s A (Settled H T E x) n X Y

private theorem definable_pStep (h : Cond V s A) {S : ZFSet.{u}} (hS : S ∈ V) (hH : H ∈ V)
    (hT : T ∈ V) (hE : E ∈ V) : Definable3 V (PStep S H T E s A) := by
  have hs := definable_settled hH hT hE
  have hn := nodes_mem h
  have h0 : DefinablePred V (fun ρ ↦ HStep s A (Settled H T E (ρ 0)) (ρ 1) (ρ 2) (ρ 3)) := by
    unfold HStep
    have hr : Definable2 V (fun n t ↦ ∀ v ∈ ran t, v = n ∨ v ∈ n) :=
      (PureDelta0.ball_ran 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).toDefinablePred
    zfdef [hs, hr]
  refine DefinablePred.ball' (.const omega_mem) (DefinablePred.ball' (.const hS)
    (DefinablePred.imp (by zfdef) (DefinablePred.bex' (.const hS)
      (DefinablePred.and (by zfdef) ?_))))
  exact (h0.reindex (fun | 0 => 4 | 1 => 2 | 2 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl

variable (hH : Coideal V H)

/-- Some node above a given one is forced into the named set by a condition with the same stem. -/
private theorem exists_pure_node (hT : T ∈ V) (hTS : IsBinarySouslinTreeIn V T)
    (h : HCond V H s A) (hpA : (coidealPoset hH).Le (code s A) p)
    (hE : Marks (coidealPoset hH) p T E) (hx : x₀ ∈ T) :
    ∃ x ∈ T, x₀ ⊆ x ∧ ∃ B ∈ H, B ⊆ A ∧ Forces (coidealPoset hH) E x (code s B) := by
  let P := coidealPoset hH
  have hHV := hH.mem
  have hEV := hE.mem
  let ι := {x : ZFSet.{u} // x ∈ T}
  let : Preorder ι := {
    le := fun x y ↦ x.val ⊆ y.val
    le_refl := fun _ _ h ↦ h
    le_trans := fun _ _ _ h k _ hx ↦ k (h hx) }
  have hmono : ∀ x y t X, x ⊆ y → y ∈ T → Settled H T E x t X → Settled H T E y t X :=
    fun x y t X hxy hy hR ↦ hR.imp (fun h' ↦ hE.up _ _ _ hy h' hxy)
      fun hR z hz hyz ↦ hR z hz fun _ h ↦ hyz (hxy h)
  have hher (x) : HHereditary V H s A (Settled H T E x) := fun t X Y _ hX hY _ hYX hR ↦
    hR.imp (fun h' ↦ hE.down _ _ _ h' (hX.le_shrink hH hY hYX))
      fun hR z hz hxz Z hZ hZY ↦ hR z hz hxz Z hZ fun _ h ↦ hYX (hZY h)
  have hatt : ∀ i : ι, ∀ t X, HCond V H t X →
      ∃ j ≥ i, ∃ Y ∈ H, Y ⊆ X ∧ Settled H T E j.val t Y := by
    intro i t X hX
    by_cases he : ∃ z ∈ T, i.val ⊆ z ∧ ∃ Y ∈ H, Y ⊆ X ∧ ZFSet.pair (code t Y) z ∈ E
    · obtain ⟨z, hz, hiz, Y, hY, hYX, hb⟩ := he
      exact ⟨⟨z, hz⟩, hiz, Y, hY, hYX, .inl hb⟩
    · exact ⟨i, le_refl i, X, hX.part, fun _ h ↦ h, .inr fun z hz hiz Y hY hYX hb ↦
        he ⟨z, hz, hiz, Y, hY, hYX, hb⟩⟩
  obtain ⟨x₁, hx₁, X₀, hX₀, hXA, h0⟩ := hatt ⟨x₀, hx⟩ s A h
  have hAV := h.mem
  let S := ZFSet.sep (· ⊆ A) H
  have hSV : S ∈ V := sep_mem_of_definable (by zfdef) hHV
  have hS X : X ∈ S ↔ X ∈ H ∧ X ⊆ A := ZFSet.mem_sep
  have hSH : S ⊆ H := fun X hX ↦ ((hS X).mp hX).1
  obtain ⟨x, hxT, hxx, f, hf, hf0, hfs⟩ := hTS.exists_chain hT (prod_mem omega_mem hSV)
    (Step := PStep S H T E s A) (definable_pStep h.toCond hSV hHV hT hEV)
    (fun p x y q hxy hy hst n hn X hX hp ↦ by
      obtain ⟨Y, hY, hq, h1, h2, h3⟩ := hst n hn X hX hp
      exact ⟨Y, hY, hq, h1, h2, fun t ht hv ↦ hmono _ _ _ _ hxy hy (h3 t ht hv)⟩)
    (fun p hp y hy ↦ by
      obtain ⟨n, hn, X, hX, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨j, hj, Y, hY, hst⟩ := exists_hStep hH (ι := ι) hSH h
        (R := fun i ↦ Settled H T E i.val) (fun i j t X hij _ ↦ hmono _ _ _ _ hij j.property)
        (fun i ↦ hher i.val) n
        (fun X hX ↦ by
          obtain ⟨hXH, hXA⟩ := (hS X).mp hX
          exact ⟨_, (hS _).mpr ⟨hH.beyond_mem hXH hn, fun _ h ↦ hXA (beyond_subset h)⟩,
            beyond_subset, fun k hk ↦ (mem_beyond.mp hk).2⟩)
        (fun i t X _ _ hX _ hXA ↦ by
          obtain ⟨j, hj, Y, hY, hYX, hR⟩ := hatt i t X hX
          exact ⟨j, hj, Y, (hS Y).mpr ⟨hY, fun _ h ↦ hXA (hYX h)⟩, hYX, hR⟩)
        ⟨y, hy⟩ hX ((hS X).mp hX).2
      refine ⟨j.val, j.property, hj, _, ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_succ hn, hY⟩,
        fun n' _ X' _ he ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨Y, hY, rfl, hst⟩)
    (p₀ := ZFSet.pair ∅ X₀) (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero, (hS _).mpr ⟨hX₀, hXA⟩⟩)
    x₁.property
  obtain ⟨hfV, hff⟩ := (mem_funsIn omega_mem (prod_mem omega_mem hSV)).mp hf
  have hent (n : ℕ) : ∃ X ∈ S, apply f (zfNat n) = ZFSet.pair (zfNat n) X := by
    induction n with
    | zero => exact ⟨X₀, (hS _).mpr ⟨hX₀, hXA⟩, hf0⟩
    | succ n ih =>
      obtain ⟨X, hX, he⟩ := ih
      obtain ⟨Y, hY, hq, -⟩ := hfs n _ (zfNat_mem_omega n) X hX he
      exact ⟨Y, hY, hq⟩
  choose X hXS hXe using hent
  let g := ZFSet.pairSep (fun n Y ↦ ZFSet.pair n (ZFSet.pair n Y) ∈ f) ZFSet.omega S
  have hg : g ∈ V := pairSep_mem (by zfdef) omega_mem hSV
  have hfi := isFunction_of_isFunc hff
  have hfd {n : ℕ} : zfNat n ∈ dom f := (dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n
  have hgi (n : ℕ) (Y) : ZFSet.pair (zfNat n) Y ∈ g ↔ Y = X n := by
    constructor
    · intro hz
      obtain ⟨_, -, _, -, he, hz⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (ZFSet.pair_inj.mp ((apply_eq_of_mem hfi hz).symm.trans (hXe n))).2
    · rintro rfl
      exact ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hXS n, rfl,
        hXe n ▸ pair_apply_mem hfi hfd⟩
  have hgf : ZFSet.IsFunc ZFSet.omega S g := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, Y, hY, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hY⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      exact ⟨X n, (hgi n _).mpr rfl, fun Y hY ↦ (hgi n Y).mp hY⟩
  have hga (n : ℕ) : apply g (zfNat n) = X n :=
    apply_eq_of_mem (isFunction_of_isFunc hgf) ((hgi n _).mpr rfl)
  have hX0 : X 0 = X₀ := (ZFSet.pair_inj.mp ((hXe 0).symm.trans hf0)).2
  have hsA : HCond V H s X₀ := h.shrink hH hX₀ hXA
  obtain ⟨B, hB, hB0, hBR⟩ := fusion_of_hChain hH h (R := fun _ ↦ Settled H T E x)
    (fun _ ↦ hher x) (fun X hX ↦ (hS X).mp hX) hg hgf fun n ↦ by
      rw [hga, hga]
      obtain ⟨Y, hY, hq, hst⟩ := hfs n _ (zfNat_mem_omega n) (X n) (hXS n) (hXe n)
      obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp ((hXe (n + 1)).symm.trans hq)
      exact hst
  have hBX : B ⊆ X₀ := fun _ h ↦ hX0 ▸ hga 0 ▸ hB0 h
  have hBA : B ⊆ A := fun _ h ↦ hXA (hBX h)
  have hall : ∀ t, Node s B t → Settled H T E x t (tail t B) := by
    intro t ht
    cases ht with
    | base =>
      rw [hB.toCond.tail_eq]
      exact hher x s X₀ B .base hsA hB hXA hBX (hmono _ _ _ _ hxx hxT h0)
    | step ht hk ha => exact hBR.last hB.inf.1 ht hk ha
  refine ⟨x, hxT, fun _ h ↦ hxx (hx₁ h), B, hB.part, hBA, fun r hr ↦ ?_⟩
  obtain ⟨r', hr', y, hy, hxy, hrE⟩ := hE.dense r ((hr.trans (h.le_shrink hH hB hBA)).trans hpA)
    x hxT
  obtain ⟨t, X, hX, rfl, ht, hXB⟩ := hB.of_le hH (hr'.trans hr)
  have h1 := (hall t ht).resolve_right fun hno ↦
    hno y hy hxy X hX.part (hX.toCond.subset_tail hXB) hrE
  exact ⟨_, hr', hE.down _ _ _ h1 (hB.le_node hH ht hX hXB)⟩

/-- Below each condition, a named dense upward closed set can be decided on a whole level. -/
private theorem exists_bounded (M : CTM.{u}) (hH : Coideal M.carrier H) (hT : T ∈ M.carrier)
    (hTS : IsBinarySouslinTreeIn M.carrier T) (hE : Marks (coidealPoset hH) p T E)
    (hp : p ∈ (coidealPoset hH).P) :
    ∃ q, (coidealPoset hH).Le q p ∧ ∃ γ ∈ aleph1In M.carrier,
      Bounded (coidealPoset hH) T E q γ := by
  let P := coidealPoset hH
  have hF : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hHV := hH.mem
  have hEV := hE.mem
  have h1V := aleph1In_mem (M := M.carrier)
  have hfo := definable_forces P hEV
  obtain ⟨c, hc, hclc⟩ := exists_closed hH
  obtain ⟨C, hC, hnodes⟩ := exists_nodeList M hT hTS
  have hgood : Definable3 M.carrier (fun x t X ↦ ∃ Y ∈ H, Y ⊆ X ∧ Forces P E x (code t Y)) := by
    zfdef [hfo, dt_code (N := M.carrier) (.var 2) (.var 0)]
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := M.carrier) (domains := [H, finSeqs ZFSet.omega])
    h1V (by simp [hHV, hF]) (R := fun ν ↦ ∀ x ∈ T, ν 0 ⊆ dom x →
      ∃ Y ∈ H, Y ⊆ ν 1 ∧ Forces P E x (code (ν 2) Y))
    (DefinablePred.ball' (.const hT) (DefinablePred.imp (by zfdef)
      (hgood.app (.var 0) (.var 3) (.var 2))))
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := M.carrier) (domains := [H, finSeqs ZFSet.omega, T])
    hHV (by simp [hHV, hF, hT]) (R := fun ν ↦ ν 0 ⊆ ν 1 ∧ Forces P E (ν 3) (code (ν 2) (ν 0)))
    (by zfdef [hfo, dt_code (N := M.carrier) (.var 2) (.var 0)])
  obtain ⟨θ, K, hm, hK⟩ := exists_model (V := M.carrier) (xs := [c, C, T₁, T₂, p]) (by
    simp [hc, hC, h₁, h₂, trans P.P_mem hp])
  have hcl := hclc θ K hm (hK c (by simp))
  obtain ⟨δ, e, hL⟩ := hnodes θ K hm (hK C (by simp))
  have he := hL.mem
  obtain ⟨s, A, h, rfl⟩ := (mem_coidealP hH).mp hp
  let R (n t X : ZFSet.{u}) := ∀ x ∈ T, ZFSet.pair n x ∈ e → Forces P E x (code t X)
  have hR : Definable3 M.carrier R :=
    DefinablePred.ball' (.const hT) (DefinablePred.imp (by zfdef)
      (hfo.app (.var 0) (dt_code (.var 2) (.var 3))))
  obtain ⟨B, hB, hBA, hall⟩ := hcl.fusion hH h (hcl.part s A h (hK _ (by simp))) hR
    (fun n t X Y _ hX hY _ hYX h' x hx hn r hr ↦
      h' x hx hn r (hr.trans (hX.le_shrink hH hY hYX))) fun n t X ht hX hXK hXA ↦ by
      have hXV := hX.mem
      have htF := hX.seq
      have htV : t ∈ M.carrier := trans hF htF
      obtain ⟨γ, hγK, hγ⟩ := hm.pick (hT₁ θ K hm (hK _ (by simp)) [X, t]
        (.cons ⟨hXK, hX.part⟩ (.cons ⟨hcl.seqs htF, htF⟩ .nil))) (by
          obtain ⟨γ, hγ, hall⟩ := hTS.exists_level hT
            (P := fun x ↦ ∃ Y ∈ H, Y ⊆ X ∧ Forces P E x (code t Y))
            (hgood.app (.var 0) (.const htV) (.const hXV))
            (fun y _ z hz hyz ⟨Y, hY, hYX, hf⟩ ↦ ⟨Y, hY, hYX, fun r hr ↦
              let ⟨w, hw, hwE⟩ := hf r hr
              ⟨w, hw, hE.up _ _ _ hz hwE hyz⟩⟩) fun x hx ↦
              exists_pure_node hH hT hTS hX (h.le hH hX ht hXA) hE hx
          exact ⟨γ, ZFSet.mem_sep.mpr ⟨hγ, hall⟩⟩)
      obtain ⟨hγ1, hγ⟩ := ZFSet.mem_sep.mp hγ
      obtain ⟨a, haK, haT, hae, hγa⟩ := hL.low γ hγK hγ1 n
      obtain ⟨Y, hYK, hY⟩ := hm.pick (hT₂ θ K hm (hK _ (by simp)) [X, t, a]
        (.cons ⟨hXK, hX.part⟩ (.cons ⟨hcl.seqs htF, htF⟩ (.cons ⟨haK, haT⟩ .nil)))) (by
          obtain ⟨Y, hY, h'⟩ := hγ a haT hγa
          exact ⟨Y, ZFSet.mem_sep.mpr ⟨hY, h'⟩⟩)
      obtain ⟨hYH, hYX, hf⟩ := ZFSet.mem_sep.mp hY
      refine ⟨Y, hYH, hYK, hYX, fun x hx hn r hr ↦ ?_⟩
      obtain ⟨w, hw, hwE⟩ := hf r hr
      exact ⟨w, hw, hE.up _ _ _ hx hwE (apply_eq_of_mem (isFunction_of_isFunc hL.func) hn ▸ hae)⟩
  refine ⟨_, h.le_shrink hH hB hBA, δ, hL.level, hL.bounded hE fun n r hr ↦ ?_⟩
  obtain ⟨t, X, hX, hXr, -, -, hXR⟩ := hall n r hr
  have hn := zfNat_mem_omega.{u} n
  obtain ⟨w, hw, hwE⟩ := hXR _ (apply_mem_codomain hL.func hn) (pair_apply_mem
    (isFunction_of_isFunc hL.func) ((dom_eq_of_isFunc hL.func).symm ▸ hn)) _ (.refl hXr.mem_left)
  exact ⟨w, hw.trans hXr, hwE⟩

/-- **Souslin trees remain Souslin after Mathias forcing relative to a selective coideal.** -/
theorem coidealPoset_preserves_souslin (M : CTM.{u}) (hH : Coideal M.carrier H)
    (hT : T ∈ M.carrier) (hTS : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}}
    (hG : IsGeneric (coidealPoset hH) G) :
    IsBinarySouslinTreeIn (M.extend (coidealPoset hH) hG).carrier T :=
  souslin_of_bounded M hG hT hTS (proper_preserves_aleph1 M _ (coidealPoset_isProper hH) hG)
    fun _ _ hE hp ↦ exists_bounded M hH hT hTS hE hp

end TopologyByExample.Forcing.Mathias
