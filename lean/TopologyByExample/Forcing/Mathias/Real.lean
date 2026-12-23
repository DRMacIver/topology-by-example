/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Mathias.Decide
public import TopologyByExample.Forcing.Layer009

/-!
# The Mathias real

The union of the stems of the conditions in a generic filter is an increasing function from `ω`
to `ω`. By a fusion argument it eventually dominates every function of the ground model, and its
range is almost contained in or almost disjoint from every set of natural numbers of the ground
model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {s t v A B X Y Z n k p q g : ZFSet.{u}}

/-- The union of the stems of the conditions in `G`. -/
noncomputable def real (N G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s A, Cond N s A ∧ code s A ∈ G ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)

omit [TransitiveModel N] in
/-- The generic real is the union of the stems of the conditions in the filter. -/
theorem mem_real {x : ZFSet.{u}} :
    x ∈ real N G ↔ ∃ s A, Cond N s A ∧ code s A ∈ G ∧ x ∈ s := by
  refine ZFSet.mem_sep.trans ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
  obtain ⟨s, A, h, -, hx⟩ := h
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom h.seq).1 hx)
  exact ZFSet.pair_mem_prod.mpr
    ⟨isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega h.seq) ha, hb⟩

/-- A condition has an extension whose stem has any given length. -/
theorem exists_long (h : Cond N s A) (n : ℕ) : ∃ t, Node s A t ∧ zfNat n ∈ dom t := by
  have key : ∀ n : ℕ, ∃ t, Node s A t ∧ zfNat n ⊆ dom t := by
    intro n
    induction n with
    | zero => exact ⟨s, .base, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    | succ n ih =>
      obtain ⟨t, ht, hn⟩ := ih
      obtain ⟨k, hk⟩ := nonempty_of_inf (h.node ht).inf
      obtain ⟨hkA, hak⟩ := mem_tail.mp hk
      refine ⟨_, .step ht hkA hak, fun x hx ↦ ?_⟩
      rw [dom_snoc (ht.seq h.seq h.inf.1) (h.inf.1 hkA)]
      obtain ⟨m, hm⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (ht.seq h.seq h.inf.1))
      rw [hm] at hn ⊢
      exact zfNat_subset_iff.mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hn)) hx
  obtain ⟨t, ht, hn⟩ := key (n + 1)
  exact ⟨t, ht, hn (zfNat_mem_iff.mpr n.lt_succ_self)⟩

omit [TransitiveModel N] in
/-- The node of length `n` below a longer node. -/
theorem Node.split (hs : s ∈ finSeqs ZFSet.omega) (hB : B ⊆ ZFSet.omega) (h : Node s B v)
    (hn : n ∈ dom v) (hns : n ∉ dom s) : ∃ t k, Node s B t ∧ k ∈ B ∧ Above t k ∧ dom t = n ∧
      Node (snoc t k) B v := by
  induction h with
  | base => exact (hns hn).elim
  | @step v k hv hk hvk ih =>
    rw [dom_snoc (hv.seq hs hB) (hB hk)] at hn
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact ⟨v, k, hv, hk, hvk, rfl, .base⟩
    · obtain ⟨t, l, h1, h2, h3, h4, h5⟩ := ih hn
      exact ⟨t, l, h1, h2, h3, h4, .step h5 hk hvk⟩

/-- Each member of the filter is the code of a condition. -/
theorem exists_cond_mem (hG : IsGeneric (mathiasPoset N) G) (hp : p ∈ G) :
    ∃ s A, Cond N s A ∧ p = code s A := mem_mathiasP.mp (hG.subset hp)

/-- A definable property of the stem gives a definable property of the condition. -/
theorem definable_codeOn (Q : ZFSet.{u} → Prop) (hQ : Definable1 N Q) :
    Definable1 N (fun q ↦ ∃ s ∈ finSeqs ZFSet.omega, CodeOn q s ZFSet.omega ∧ Q s) :=
  (DefinablePred.bex_const trans (finSeqs_mem_of_mem omega_mem)
    ((((delta0_codeOn 2 1 0).toDefinablePred.spec omega_mem).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]; rfl).and
        (hQ.reindex (fun _ ↦ 0)))).of_iff fun _ _ ↦ Iff.rfl

/-- The filter contains conditions with arbitrarily long stems. -/
theorem exists_long_mem (hG : IsGeneric (mathiasPoset N) G) (hn : n ∈ ZFSet.omega) :
    ∃ s A, Cond N s A ∧ code s A ∈ G ∧ n ∈ dom s := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hd : Definable1 N (fun s ↦ zfNat m ∈ dom s) :=
    ((PureDelta0.mem_dom 0 1).toDefinablePred.spec (trans omega_mem hn)).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨q, hq, ⟨s, hs, hqs, hns⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (definable_codeOn _ hd) fun q hq _ ↦ by
      obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hq
      obtain ⟨t, ht, hmt⟩ := exists_long h m
      have hc := h.node ht
      exact ⟨_, code_mem_P hc, code_le_code h hc ht (tail_subset _ _), t, hc.seq,
        (codeOn_iff (trans (mathiasPoset N).P_mem (code_mem_P hc)) hc.seq).mpr ⟨_, hc, rfl⟩, hmt⟩
  obtain ⟨A, h, rfl⟩ := (codeOn_iff (trans (mathiasPoset N).P_mem (hG.subset hq)) hs).mp hqs
  exact ⟨s, A, h, hq, hns⟩

/-- Two conditions of the filter have a common extension in it. -/
theorem exists_common_mem (hG : IsGeneric (mathiasPoset N) G) (h : Cond N s A)
    (hs : code s A ∈ G) (h' : Cond N t B) (ht : code t B ∈ G) :
    ∃ v X, Cond N v X ∧ code v X ∈ G ∧ Node s A v ∧ X ⊆ A ∧ Node t B v ∧ X ⊆ B := by
  obtain ⟨r, hr, h1, h2⟩ := hG.directed hs ht
  obtain ⟨v, X, hX, rfl, hn, hXA⟩ := cond_of_le h h1
  obtain ⟨h3, h4⟩ := (code_le_code_iff h' hX).mp h2
  exact ⟨v, X, hX, hr, hn, hXA, h3, h4⟩

/-- The generic real is a function on the natural numbers. -/
theorem isFunc_real (hG : IsGeneric (mathiasPoset N) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (real N G) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨s, A, h, hs, hns⟩ := exists_long_mem hG hn
  obtain ⟨k, hk⟩ := mem_dom.mp hns
  refine ⟨k, mem_real.mpr ⟨s, A, h, hs, hk⟩, fun l hl ↦ ?_⟩
  obtain ⟨t, B, h', ht, hl⟩ := mem_real.mp hl
  obtain ⟨v, X, hX, -, h1, -, h2, -⟩ := exists_common_mem hG h hs h' ht
  exact (finSeqs_isFunction hX.seq).2 _ _ _ (h2.subset hl) (h1.subset hk)

/-- The part of the generic real beyond the stem of a condition of the filter. -/
theorem exists_branch (hG : IsGeneric (mathiasPoset N) G) (h : Cond N s B)
    (hs : code s B ∈ G) (hn : n ∈ ZFSet.omega) (hns : n ∉ dom s) :
    ∃ t k, Node s B t ∧ k ∈ B ∧ Above t k ∧ dom t = n ∧ apply (real N G) n = k ∧
      code (snoc t k) (tail (snoc t k) B) ∈ G := by
  obtain ⟨u, C, h', hu, hnu⟩ := exists_long_mem hG hn
  obtain ⟨v, X, hX, hv, h1, hXB, h2, -⟩ := exists_common_mem hG h hs h' hu
  obtain ⟨t, k, h3, hk, hak, hd, h4⟩ := h1.split h.seq h.inf.1
    (finSeqs_subset_dom_of_subset h2.subset hnu) hns
  have hc := h.node (.step h3 hk hak)
  refine ⟨t, k, h3, hk, hak, hd, apply_eq_of_mem (isFunction_of_isFunc (isFunc_real hG))
    (mem_real.mpr ⟨v, X, hX, hv, h4.subset (mem_snoc.mpr (.inl (by rw [hd])))⟩),
    hG.upward hv (code_mem_P hc) (code_le_code hc hX
      (h4.of_subset hc.seq h.inf.1 .base h4.subset) fun l hl ↦ ?_)⟩
  exact mem_tail.mpr ⟨hXB hl, h4.above (hX.above l hl)⟩

/-- A fusion below a condition of the filter gives a condition of the filter. -/
theorem generic_fusion (hG : IsGeneric (mathiasPoset N) G) (hp : p ∈ G)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hs : ∀ t X Y, Cond N t X → Cond N t Y → Y ⊆ X → (mathiasPoset N).Le (code t X) p →
      R t X → R t Y)
    (hd : ∀ t X, Cond N t X → (mathiasPoset N).Le (code t X) p →
      ∃ Y, Cond N t Y ∧ Y ⊆ X ∧ R t Y) :
    ∃ s B, Cond N s B ∧ code s B ∈ G ∧ (mathiasPoset N).Le (code s B) p ∧
      ∀ t, Node s B t → R t (tail t B) := by
  have hT : IsTransitiveClass N := trans
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  let Q (q : ZFSet.{u}) := ∃ s ∈ finSeqs ZFSet.omega, CodeOn q s ZFSet.omega ∧
    ∀ t ∈ finSeqs ZFSet.omega, Flat s q t → ∀ X ∈ N,
      ((∀ k ∈ X, k ∈ ZFSet.omega ∧ snoc s k ∈ q ∧ Above t k) ∧
        ∀ k ∈ ZFSet.omega, snoc s k ∈ q → Above t k → k ∈ X) → R t X
  have hQ : Definable1 N Q := by
    have h1 : DefinablePred N (fun ρ ↦ CodeOn (ρ 1) (ρ 0) ZFSet.omega) :=
      ((delta0_codeOn 2 1 0).toDefinablePred.spec omega_mem).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    have h2 : DefinablePred N (fun ρ ↦ (∀ k ∈ ρ 0, k ∈ ZFSet.omega ∧ snoc (ρ 2) k ∈ ρ 3 ∧
        Above (ρ 1) k) ∧ ∀ k ∈ ZFSet.omega, snoc (ρ 2) k ∈ ρ 3 → Above (ρ 1) k → k ∈ ρ 0) :=
      (((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and ((PureDelta0.snoc_mem 5 4 0).and
        (delta0_above 3 0)))).and (PureDelta0.ball 0 ((PureDelta0.snoc_mem 5 4 0).imp
          ((delta0_above 3 0).imp (PureDelta0.mem 0 2))))).toDefinablePred.spec
            omega_mem).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hT hF (h1.and (DefinablePred.ball_const hT hF
      ((delta0_flat 1 2 0).toDefinablePred.imp (DefinablePred.all
        (h2.imp (hR.reindex (fun | 0 => 1 | _ => 0)))))))).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨q, hq, ⟨s, hsF, hc, hall⟩, hqp⟩ := hG.meets_definable_denseBelow hp hQ
    fun q hq hqp ↦ by
      obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hq
      have hle {t X} (hX : Cond N t X) (ht : Node s A t) (hXA : X ⊆ A) :
          (mathiasPoset N).Le (code t X) p := (code_le_code h hX ht hXA).trans hqp
      obtain ⟨B, hB, hBA, hall⟩ := fusion h hR
        (fun t X Y ht hX hY hXA hYX ↦ hs t X Y hX hY hYX (hle hX ht hXA))
        fun t X ht hX hXA ↦ hd t X hX (hle hX ht hXA)
      refine ⟨_, code_mem_P hB, h.le_shrink hB hBA, s, h.seq,
        (codeOn_iff (trans (mathiasPoset N).P_mem (code_mem_P hB)) h.seq).mpr ⟨B, hB, rfl⟩,
        fun t ht hf X _ hX ↦ ?_⟩
      have he : X = tail t B := ZFSet.ext fun k ↦ ⟨fun hk ↦ ?_, fun hk ↦ ?_⟩
      · exact he ▸ hall t ((node_iff h.seq hB.inf.1 ht).mpr hf)
      · obtain ⟨h1, h2, h3⟩ := hX.1 k hk
        exact mem_tail.mpr ⟨(snoc_mem_code h.seq hB.inf.1 h1).mp h2, h3⟩
      · obtain ⟨h1, h2⟩ := mem_tail.mp hk
        have h3 := hB.inf.1 h1
        exact hX.2 k h3 ((snoc_mem_code h.seq hB.inf.1 h3).mpr h1) h2
  obtain ⟨B, hB, rfl⟩ := (codeOn_iff (trans (mathiasPoset N).P_mem (hG.subset hq)) hsF).mp hc
  refine ⟨s, B, hB, hq, hqp, fun t ht ↦ ?_⟩
  have hts := ht.seq hsF hB.inf.1
  refine hall t hts ((node_iff hsF hB.inf.1 hts).mp ht) _ (tail_mem (trans hF hts) hB.mem)
    ⟨fun k hk ↦ ?_, fun k hk h1 h2 ↦ ?_⟩
  · obtain ⟨h1, h2⟩ := mem_tail.mp hk
    exact ⟨hB.inf.1 h1, (snoc_mem_code hsF hB.inf.1 (hB.inf.1 h1)).mpr h1, h2⟩
  · exact mem_tail.mpr ⟨(snoc_mem_code hsF hB.inf.1 hk).mp h1, h2⟩

/-- The generic real eventually dominates every function of the ground model. -/
theorem real_dominates (hG : IsGeneric (mathiasPoset N) G) (hg : g ∈ omegaFunsIn N) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ∈ apply (real N G) n := by
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨s, B, h, hs, -, hall⟩ := generic_fusion hG hG.one_mem
    (R := fun t X ↦ ∀ k ∈ X, ∀ a ∈ dom g, ∀ b ∈ ran g, ZFSet.pair a b ∈ g → dom t = a → b ∈ k)
    ((((PureDelta0.ball 2 (PureDelta0.ball_dom 1 (PureDelta0.ball_ran 2
      ((PureDelta0.pair_mem 1 0 3).imp ((((PureDelta0.ball_dom 4 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 5)))).imp
          (PureDelta0.mem 0 2)))))).toDefinablePred.spec hgN)).of_iff fun _ _ ↦ by
            simp only [envCons_zero, envCons_succ]
            refine forall₂_congr fun k _ ↦ forall₂_congr fun a _ ↦ forall₂_congr fun b _ ↦
              imp_congr_right fun _ ↦ imp_congr_left
                ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨h.1 x, h.2 x⟩,
                  fun h ↦ h ▸ ⟨fun _ h ↦ h, fun _ h ↦ h⟩⟩)
    (fun t X Y _ _ hYX _ h k hk ↦ h k (hYX hk)) fun t X hX _ ↦ by
      obtain ⟨Y, hY, hYi, hYX, hb⟩ := exists_beyond hX.mem hX.inf
        (apply_mem_codomain hgf (finSeqs_dom_mem_omega hX.seq))
      refine ⟨Y, hX.shrink hY hYi hYX, hYX, fun k hk a _ b _ hab hd ↦ ?_⟩
      subst hd
      exact apply_eq_of_mem hgi hab ▸ hb k hk
  refine ⟨dom s, finSeqs_dom_mem_omega h.seq, fun n hn hsn ↦ ?_⟩
  obtain ⟨t, k, ht, hk, hak, hd, he, -⟩ := exists_branch hG h hs hn
    fun h ↦ ZFSet.mem_irrefl _ (hsn h)
  have hp := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hn)
  rw [he]
  exact hall t ht k (mem_tail.mpr ⟨hk, hak⟩) n (mem_dom.mpr ⟨_, hp⟩) _ (mem_ran.mpr ⟨_, hp⟩) hp hd

/-- The range of the generic real is almost contained in or almost disjoint from every set of
the ground model. -/
theorem real_homogeneous (hG : IsGeneric (mathiasPoset N) G) (hZ : Z ∈ N) :
    ∃ m ∈ ZFSet.omega, (∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∈ Z) ∨
      ∀ n ∈ ZFSet.omega, m ⊆ n → apply (real N G) n ∉ Z := by
  obtain ⟨s, B, h, hs, -, hall⟩ := generic_fusion hG hG.one_mem
    (R := fun _ X ↦ (∀ k ∈ X, k ∈ Z) ∨ ∀ k ∈ X, k ∉ Z)
    ((((PureDelta0.ball 2 (PureDelta0.mem 0 1)).or
      (PureDelta0.ball 2 (PureDelta0.mem 0 1).not)).toDefinablePred.spec hZ).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ])
    (fun t X Y _ _ hYX _ h ↦ h.imp (fun h k hk ↦ h k (hYX hk)) fun h k hk ↦ h k (hYX hk))
    fun t X hX _ ↦ by
      by_cases hi : IsInfiniteSubOmega (X ∩ Z)
      · exact ⟨_, hX.shrink (inter_mem hX.mem hZ) hi fun _ h ↦ (ZFSet.mem_inter.mp h).1,
          fun _ h ↦ (ZFSet.mem_inter.mp h).1, .inl fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
      have hb : ∃ n ∈ ZFSet.omega, ∀ k ∈ X ∩ Z, n ∉ k := by
        by_contra hno
        push Not at hno
        exact hi ⟨fun _ h ↦ hX.inf.1 (ZFSet.mem_inter.mp h).1, hno⟩
      obtain ⟨n, hn, hb⟩ := hb
      obtain ⟨Y, hY, hYi, hYX, hYn⟩ := exists_beyond hX.mem hX.inf hn
      exact ⟨Y, hX.shrink hY hYi hYX, hYX, .inr fun k hk hkZ ↦
        hb k (ZFSet.mem_inter.mpr ⟨hYX hk, hkZ⟩) (hYn k hk)⟩
  have hB := hall s .base
  rw [h.tail_eq] at hB
  refine ⟨dom s, finSeqs_dom_mem_omega h.seq, hB.imp (fun hB n hn hsn ↦ ?_) fun hB n hn hsn ↦ ?_⟩
  all_goals
    obtain ⟨t, k, -, hk, -, -, he, -⟩ := exists_branch hG h hs hn
      fun h ↦ ZFSet.mem_irrefl _ (hsn h)
    exact he ▸ hB k hk

/-- Terms of the generic real beyond a stem increase. -/
theorem real_strictMono (hG : IsGeneric (mathiasPoset N) G) {i j : ZFSet.{u}}
    (hj : j ∈ ZFSet.omega) (hij : i ∈ j) : apply (real N G) i ∈ apply (real N G) j := by
  obtain ⟨s, A, h, hs, hjs⟩ := exists_long_mem hG hj
  have hi : i ∈ dom s := (isOrdinal_omega.mem
    (finSeqs_dom_mem_omega h.seq)).isTransitive _ hjs hij
  obtain ⟨a, ha⟩ := mem_dom.mp hi
  obtain ⟨b, hb⟩ := mem_dom.mp hjs
  have hf := isFunction_of_isFunc (isFunc_real hG)
  rw [apply_eq_of_mem hf (mem_real.mpr ⟨s, A, h, hs, ha⟩),
    apply_eq_of_mem hf (mem_real.mpr ⟨s, A, h, hs, hb⟩)]
  exact (increasing_iff h.seq).mp h.incr _ _ hb _ _ ha hij

end Filter

variable (M : CTM.{u}) {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M.carrier) G)

/-- The generic real belongs to the generic extension. -/
theorem real_mem : real M.carrier G ∈ (M.extend _ hG).carrier := by
  have : TransitiveModel (genericExtension M.carrier (mathiasPoset M.carrier).P G) :=
    (M.extend _ hG).model
  have hGs := genericSet_mem_genericExtension (mathiasPoset M.carrier) hG.toIsFilter
  have he : real M.carrier G = ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (mathiasPoset M.carrier) G,
      ∃ s ∈ finSeqs ZFSet.omega, CodeOn p s ZFSet.omega ∧ x ∈ s)
        (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext x
    rw [real, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨s, A, h, hs, hx⟩
      exact ⟨_, (mem_genericSet hG.subset).mpr hs, s, h.seq,
        (codeOn_iff (trans (mathiasPoset M.carrier).P_mem (hG.subset hs)) h.seq).mpr
          ⟨A, h, rfl⟩, hx⟩
    · rintro ⟨p, hp, s, hs, hc, hx⟩
      have hp := (mem_genericSet hG.subset).mp hp
      obtain ⟨A, h, rfl⟩ := (codeOn_iff
        (trans (mathiasPoset M.carrier).P_mem (hG.subset hp)) hs).mp hc
      exact ⟨s, A, h, hp, hx⟩
  rw [he]
  exact sep_mem_of_definable ((((PureDelta0.bex 2 (PureDelta0.bex 1
    ((delta0_codeOn 1 0 3).and (PureDelta0.mem 5 0)))).toDefinablePred.spec
      (finSeqs_mem_of_mem omega_mem) |>.spec omega_mem).spec hGs).of_iff
        fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) (prod_mem omega_mem omega_mem)

/-- The generic real is a function on `ω` in the generic extension. -/
theorem real_mem_omegaFunsIn : real M.carrier G ∈ omegaFunsIn (M.extend _ hG).carrier :=
  mem_omegaFunsIn.mpr ⟨real_mem M hG, isFunc_real hG⟩

end TopologyByExample.Forcing.Mathias
