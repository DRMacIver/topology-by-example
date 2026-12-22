/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Limit
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# The first stage and the list of tasks

A positive table whose tree meets the line gives a first stage. The tasks in a countable submodel
are listed by a sequence in the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PartitionQSet

open TransitiveModel PartitionTight BoundedQSet Encodable PPointLimit PartitionForcing
  ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {θ N C Ω B A e Y T P p : ZFSet.{u}} {w : Node} {ℓ : Line.{u}}

/-- The table with larger labels belongs to the submodel. -/
theorem shade_mem (h : ArithModel V θ N) (hP : P ∈ N) (hT : T ∈ N) (w : Node) (n c : ℕ) :
    shade P T w n c ∈ N := by
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  have hω := h.omega
  have hq : nd [n, c] ∈ N := h.nat _
  have hw : nd w ∈ N := h.nat _
  obtain ⟨J, hJ, hJd⟩ := h.exists_rel (E := fun v u q _ _ ↦ Under (q.getD 0 0) v u ∧
    encode (v.take (q.getD 0 0)) ≤ q.getD 1 0) (ar_root h𝒩)
  have hi := h.initial_mem
  have := sep_mem_model h.model (prod_mem_submodel h.model hP hω) (R := fun z ↦ ∃ s ∈ P,
    ∃ u ∈ ZFSet.omega.{u}, z = ZFSet.pair s u ∧ ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair (nd w) v ∈ initial ∧ J v u (nd [n, c]) u u ∧ ZFSet.pair s v ∈ T)
    (by bdef hne [hJd _ _ _ _ _ (.var hne 0) (.var hne 1) (.const hq) (.var hne 1) (.var hne 1)])
  convert this using 1
  ext z
  rw [shade, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ?_
  simp only [PartitionTight.exists_node, hJ, initial, mem_nodeRel]
  constructor
  · rintro ⟨s, u, rfl, v, h1, h2, h3, h4⟩
    exact ⟨s, (ZFSet.pair_mem_prod.mp hz).1, u, rfl, v, h1, ⟨h2, h3⟩, h4⟩
  · rintro ⟨s, -, u, rfl, v, h1, ⟨h2, h3⟩, h4⟩
    exact ⟨s, u, rfl, v, h1, h2, h3, h4⟩

/-- The order of the coding forcing between conditions. -/
theorem pair_le_iff {a b : ZFSet.{u}} (ha : a ∈ Cnd V B A e Y) (hb : b ∈ Cnd V B A e Y) :
    ZFSet.pair a b ∈ codeLe V (aleph1In V) B A e Y ↔ a ⊆ b :=
  pair_mem_codeLe.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩

/-- **The first stage.** -/
theorem exists_start (h : ArithModel V θ N) (hP : Params N (Cnd V B A e Y) A e)
    (hle : codeLe V (aleph1In V) B A e Y ∈ N) (hp : p ∈ N) (hpP : p ∈ Cnd V B A e Y) (hT : T ∈ N)
    (hTt : PosTable C Ω (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) T p w)
    (hm : Meets C ℓ (treeAt (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) T p) w) :
    ∃ g, ∃ H ∈ N, Stage C Ω (Cnd V B A e Y) e N ℓ p w
      (shade (Cnd V B A e Y) T w w.length (encode w)) g (famOf H) := by
  set P := Cnd V B A e Y with hPdef
  set le := codeLe V (aleph1In V) B A e Y with hledef
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  have hω := h.omega
  have hPN := hP.carrier
  have hr := hP.seqs
  -- Choose a condition for each node of the tree.
  let W (a r : ZFSet.{u}) := (ZFSet.pair r p ∈ le ∧ ZFSet.pair r a ∈ T) ∨
    ((¬ ∃ r' ∈ P, ZFSet.pair r' p ∈ le ∧ ZFSet.pair r' a ∈ T) ∧ r = p)
  have hWN : ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ r ∈ P, z = ZFSet.pair a r ∧ W a r)
      (ZFSet.prod ZFSet.omega P) ∈ N :=
    sep_mem_model h.model (prod_mem_submodel h.model hω hPN) (by unfold W; bdef hne)
  obtain ⟨f, hf, hfW, hfe, hfu⟩ := exists_uniformization h.model hω hPN hWN
  have hfi {a r : ZFSet.{u}} (h : ZFSet.pair a r ∈ f) : W a r := by
    obtain ⟨-, a', -, r', -, he, h⟩ := ZFSet.mem_sep.mp (hfW _ h)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  have hex (a : ℕ) : ∃ r ∈ P, ZFSet.pair (zfNat a) r ∈ f := by
    have ha := zfNat_mem_omega.{u} a
    have hW {r : ZFSet.{u}} (hr : r ∈ P) (h : W (zfNat a) r) := hfe _ ha r hr
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hr⟩, _, ha, r, hr, rfl, h⟩)
    by_cases h1 : ∃ r' ∈ P, ZFSet.pair r' p ∈ le ∧ ZFSet.pair r' (zfNat a) ∈ T
    · obtain ⟨r, hr, h2⟩ := h1
      exact hW hr (.inl h2)
    · exact hW hpP (.inr ⟨h1, rfl⟩)
  let g := ZFSet.sep (fun z ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ s ∈ rndBinSeqs.{u}, z = ZFSet.pair a s ∧
    ∃ r ∈ P, ZFSet.pair a r ∈ f ∧ s ∈ r) (ZFSet.prod ZFSet.omega rndBinSeqs)
  have hg : g ∈ N := sep_mem_model h.model (prod_mem_submodel h.model hω hr) (by bdef hne)
  have hcond {a : ℕ} {r : ZFSet.{u}} (hr : r ∈ P) (h : ZFSet.pair (zfNat a) r ∈ f) :
      cond g a = r := by
    refine ((isCond_iff (hP.sub r hr)).mp fun s hs ↦ ⟨fun hsr ↦ ?_, fun hsg ↦ ?_⟩).symm
    · exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega a, hs⟩, _,
        zfNat_mem_omega a, s, hs, rfl, r, hr, h, hsr⟩
    · obtain ⟨-, a', -, s', -, he, r', hr', h', hs'⟩ := ZFSet.mem_sep.mp hsg
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rwa [hfu _ (zfNat_mem_omega a) _ hr _ hr' h h']
  have hgP (a : ℕ) : cond g a ∈ P := by
    obtain ⟨r, hr, h⟩ := hex a
    rwa [hcond hr h]
  have hu {u : Node} (hu : u ∈ treeAt P le T p) : cond g (encode u) ⊆ p ∧
      ZFSet.pair (cond g (encode u)) (nd u) ∈ T := by
    obtain ⟨r, hr, h1⟩ := hex (encode u)
    rw [hcond hr h1]
    rcases hfi h1 with h2 | h2
    · exact ⟨(pair_le_iff hr hpP).mp h2.1, h2.2⟩
    · exact (h2.1 hu).elim
  let G : Set (Node × St) := {q | q.1 ∈ treeAt P le T p ∧ q.2 = (encode q.1, [])}
  have hG : Ar (reals N) (· ∈ G) := by
    have h1 : Ar (reals N) (· ∈ treeAt P le T p) := h.ar (R := fun x ↦ ∃ r ∈ P,
      ZFSet.pair r p ∈ le ∧ ZFSet.pair r x ∈ T) (by bdef hne) fun _ ↦ Iff.rfl
    exact .and h𝒩 (h1.comp h𝒩 (f := fun q : Node × St ↦ q.1) .fst)
      (.eq h𝒩 .snd (Primrec.pair (Primrec.encode.comp .fst) (.const [])))
  have hmem {u : Node} {s : St} (h : (u, s) ∈ G) : u ∈ treeAt P le T p ∧ s = (encode u, []) := h
  have hin {u : Node} (h : u ∈ treeAt P le T p) : (u, (encode u, [])) ∈ G := ⟨h, rfl⟩
  refine ⟨g, famSet G, famSet_mem h hG, ?_⟩
  rw [famOf_famSet]
  refine ⟨hp, hpP, shade_mem h hPN hT _ _ _, hg, hG, tab_shade (fun a ha b hb ↦ pair_le_iff ha hb)
    hpP hTt, hgP, fun u s hs hw ↦ ?_, fun u s hs hw b hb m ↦ ?_, fun u x s hs hw ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨h1, rfl⟩ := hmem hs
    obtain ⟨h2, h3⟩ := hu h1
    refine ⟨h2, fun k hk ↦ (List.not_mem_nil hk).elim, fun t ht hts _ ↦ mem_shade.mpr ⟨ht, u, hw,
      .refl _ _, ?_, hTt.down _ (hgP _) t ht u ((pair_le_iff (hgP _) hpP).mpr h2)
        ((pair_le_iff ht (hgP _)).mpr hts) h3⟩⟩
    rw [← List.prefix_iff_eq_take.mp hw]
  · obtain ⟨⟨r, hr, hrp, h1⟩, -⟩ := hmem hs
    obtain ⟨r', hr', h2, x, hx, h3⟩ := hTt.ext r hr u hrp hw h1 b hb m
    exact ⟨x, hx, _, hin ⟨r', hr', (pair_le_iff hr' hpP).mpr fun _ h ↦ (pair_le_iff hr hpP).mp hrp
      ((pair_le_iff hr' hr).mp h2 h), h3⟩⟩
  · obtain ⟨⟨r, hr, hrp, h1⟩, -⟩ := hmem hs
    exact ⟨_, hin ⟨r, hr, hrp, hTt.closed r hr u x hrp hw h1⟩⟩
  · obtain ⟨u, hu, h1⟩ := hm n
    exact ⟨u, ⟨_, hin hu⟩, h1⟩

/-- **The list of tasks.** The tasks in the submodel are listed by a sequence in the model. -/
theorem exists_tasks (S : Setting V B A e Y) (h : ArithModel V θ N) (hP : Cnd V B A e Y ∈ N)
    (hC : C ∈ N) (hΩ : Ω ∈ N) : ∃ τ ∈ V, ∃ D T l : ℕ → ZFSet.{u},
      (∀ n, IsTask V C Ω B A e Y N (D n) (T n) (l n)) ∧
      (∀ n t, ZFSet.pair (zfNat n) t ∈ τ ↔ t = ZFSet.pair (D n) (ZFSet.pair (T n) (l n))) ∧
      ∀ D' T' l', IsTask V C Ω B A e Y N D' T' l' → ∃ n, D n = D' ∧ T n = T' ∧ l n = l' := by
  have hm := h.model
  have hN := hm.elem.1
  have hω := omega_mem (M := V)
  have hPV := S.memC
  have hle : codeLe V (aleph1In V) B A e Y ∈ V :=
    (codePoset V aleph1In_mem S.memB S.memA S.meme S.memY).le_mem
  have h1 : (aleph1In V) ∈ V := aleph1In_mem
  have hr := rndBinSeqs_mem (M := V)
  have h0 : nd [] ∈ V := trans omega_mem (zfNat_mem_omega _)
  have hd := definable_posF (hm.trans (h.stepSet_mem hC hΩ)) (hm.trans h.oneStep_mem)
    (hm.trans h.initial_mem) (prod_mem (hm.trans hΩ) hω) hPV hle
  let X := ZFSet.sep (fun t ↦ ∃ D ∈ N, ∃ T ∈ N, ∃ l ∈ N, t = ZFSet.pair D (ZFSet.pair T l) ∧
    ((∀ s ∈ D, s ∈ Cnd V B A e Y) ∧ (∀ r ∈ D, ∀ s ∈ Cnd V B A e Y, s ⊆ r → s ∈ D) ∧
      ∀ r ∈ Cnd V B A e Y, r ⊆ rndBinSeqs → ∃ s ∈ D, s ⊆ r) ∧
    PosF (stepSet C Ω) oneStep initial (ZFSet.prod Ω ZFSet.omega) (Cnd V B A e Y)
      (codeLe V (aleph1In V) B A e Y) T rndBinSeqs (nd []) ∧
    (∀ s ∈ Cnd V B A e Y, ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ZFSet.pair s' (nd []) ∈ T) ∧
    l ∈ aleph1In V) N
  have hX : X ∈ V := sep_mem_of_definable (by zfdef [hd]) hN
  have hpair {a b : ZFSet.{u}} (ha : a ∈ N) (hb : b ∈ N) : ZFSet.pair a b ∈ N :=
    elemSubmodel_pair_mem hm.mem hm.regular hm.omega hm.elem.2.2 ha hb
  have hXi {t : ZFSet.{u}} : t ∈ X ↔ ∃ D T l, t = ZFSet.pair D (ZFSet.pair T l) ∧
      IsTask V C Ω B A e Y N D T l := by
    rw [ZFSet.mem_sep]
    simp only [posF_iff]
    constructor
    · rintro ⟨-, D, hD, T, hT, l, hl, rfl, ⟨k1, k2, k3⟩, k4, k5, k6⟩
      exact ⟨D, T, l, rfl, hD, ⟨fun s hs ↦ k1 s hs, k2, k3⟩, hT, k4, k5, hl, k6⟩
    · rintro ⟨D, T, l, rfl, k⟩
      exact ⟨hpair k.memD (hpair k.memT k.meml), D, k.memD, T, k.memT, l, k.meml, rfl,
        ⟨fun s hs ↦ k.dense.sub hs, k.dense.down, k.dense.dense⟩, k.table, k.root, k.index⟩
  have hemp : (∅ : ZFSet.{u}) ∈ N :=
    elemSubmodel_empty_mem hm.mem hm.regular hm.omega hm.elem.2.2 h.nonempty
  have hx₀ : ZFSet.pair (Cnd V B A e Y) (ZFSet.pair (ZFSet.prod (Cnd V B A e Y) ZFSet.omega) ∅)
      ∈ X := hXi.mpr ⟨_, _, _, rfl, hP, ⟨fun _ h ↦ h, fun _ _ s hs _ ↦ hs,
        fun r hr _ ↦ ⟨r, hr, fun _ h ↦ h⟩⟩, prod_mem_submodel hm hP h.omega,
        posTable_full (fun r hr ↦ (pair_le_iff hr hr).mpr fun _ h ↦ h) (fun _ h ↦ h),
        fun s hs ↦ ⟨s, hs, fun _ h ↦ h, ZFSet.pair_mem_prod.mpr ⟨hs, nd_mem_omega _⟩⟩, hemp,
        omega_subset_alephNatIn 1 ZFSet.omega_zero⟩
  obtain ⟨τ, hτ, hτf, hτs⟩ := hasSurjectionIn_of_hasInjectionIn hX hω hx₀
    (hasInjectionIn_trans hX hN hω
      (hasInjectionIn_of_subset hX fun _ hx ↦ (ZFSet.mem_sep.mp hx).1) hm.elem.2.1)
  have hfn := isFunction_of_isFunc hτf
  have hval (n : ℕ) := hXi.mp (apply_mem_codomain hτf (zfNat_mem_omega n))
  choose D T l ht hD using hval
  have hτi (n : ℕ) (t : ZFSet.{u}) :
      ZFSet.pair (zfNat n) t ∈ τ ↔ t = ZFSet.pair (D n) (ZFSet.pair (T n) (l n)) := by
    have h2 := pair_apply_mem hfn ((dom_eq_of_isFunc hτf).symm ▸ zfNat_mem_omega n)
    rw [← ht n]
    exact ⟨fun h ↦ hfn.2 _ _ _ h h2, fun h ↦ h ▸ h2⟩
  refine ⟨τ, hτ, D, T, l, hD, hτi, fun D' T' l' h' ↦ ?_⟩
  obtain ⟨n, hn, h2⟩ := hτs _ (hXi.mpr ⟨D', T', l', rfl, h'⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp ((hτi n _).mp h2)
  obtain ⟨h4, h5⟩ := ZFSet.pair_inj.mp h4
  exact ⟨n, h3.symm, h4.symm, h5.symm⟩

end TopologyByExample.Forcing.PartitionQSet
