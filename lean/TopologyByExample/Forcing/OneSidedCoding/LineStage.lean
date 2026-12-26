/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionQSet.Stage
public import TopologyByExample.Forcing.OneSidedCoding.LineExtend
import TopologyByExample.Forcing.PPoint.LimitReflect
import TopologyByExample.Forcing.ProperModels.TraceReflect

/-!
# One stage of the fusion for the one-sided coding

We pass from one stage of the fusion to the next. The points of the row of the tower at the height
of the submodel are the marks of the line, and those up to the length of the new node stay free.
The proof follows `PartitionQSet/Stage.lean`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.OneSidedLines

open TransitiveModel PartitionTight PartitionQSet Encodable PPointLimit PartitionForcing
  ProperIteration
open BoundedQSet (Has Free IsCode IsTower Open Corner Ev ev_iff not_free definable_free
  empty_mem_two one_mem_two Free.mono Has.mono)
open OneSidedCoding (Setting Cnd codeLe codePoset codePoset_le codeP_subset fr_iff mem_codeP
  pair_mem_codeLe)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N C Ω B A e Y D T l p U g : ZFSet.{u}}
  {w : Node} {G : Set (Node × St)} {F : List ℕ} {ℓ : Line.{u}}

/-- Nodes in a positive table can be found for all extensions of a condition which are defined on
a finite set, with a bound for their codes. These extensions also belong to a dense open set. -/
theorem exists_enter (S : Setting V B A e Y) {n : ℕ} {r : ZFSet.{u}} {u : Node}
    (hU : Tab C Ω (Cnd V B A e Y) U n p) (hr : r ∈ Cnd V B A e Y) (hrp : r ⊆ p) (hf : Off e r F)
    (hd : Dcd e (Cnd V B A e Y) U r F u) (hD : Open (Cnd V B A e Y) p D)
    (hT : ∀ s ∈ Cnd V B A e Y, s ⊆ p → ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ∃ v : Node,
      v.length = u.length ∧ ZFSet.pair s' (nd v) ∈ T)
    (hTd : ∀ s ∈ Cnd V B A e Y, ∀ s' ∈ Cnd V B A e Y, s' ⊆ s → ∀ v : Node,
      ZFSet.pair s (nd v) ∈ T → ZFSet.pair s' (nd v) ∈ T) (hl : l ∈ aleph1In V) :
    ∃ K, ∃ t ∈ Cnd V B A e Y, Reach (Cnd V B A e Y) A e
      (U ∩ ZFSet.prod D ZFSet.omega) T l r F u u.length K t := by
  obtain ⟨K, -, t, ht, h1, h2, h3⟩ := exists_off S (σ := ℕ) (Γ := fun K s ↦
    ZFSet.pair s (nd u) ∈ U ∧ s ∈ D ∧ ∃ v : Node, v.length = u.length ∧ encode v ≤ K ∧
      ZFSet.pair s (nd v) ∈ T) hr hf (fun K s hs hsr hsF ↦ by
      have hsp : s ⊆ p := fun _ h ↦ hrp (hsr h)
      obtain ⟨s₁, hs₁, h1⟩ := hD.dense s hs hsp
      have hs₁P := hD.sub hs₁
      obtain ⟨s₂, hs₂, h2, v, hv, h3⟩ := hT s₁ hs₁P fun _ h ↦ hsp (h1 h)
      exact ⟨max K (encode v), le_max_left _ _, s₂, hs₂, fun _ h ↦ h1 (h2 h),
        hU.down s hs hsp s₂ hs₂ (fun _ h ↦ h1 (h2 h)) u (hd s hs hsr hsF),
        hD.down s₁ hs₁ s₂ hs₂ h2, v, hv, le_max_right _ _, h3⟩)
    (fun K K' s s' ⟨h1, h2, v, h3, h4, h5⟩ hK hs hsr hs' hss ↦
      ⟨hU.down s hs (fun _ h ↦ hrp (hsr h)) s' hs' hss u h1, hD.down s h2 s' hs' hss, v, h3,
        h4.trans hK, hTd s hs s' hs' hss v h5⟩) 0
  obtain ⟨t', ht', h4, h5, h6⟩ := exists_alm S ht h2 hl
  refine ⟨K, t', ht', fun _ h ↦ h1 (h4 h), h5, fun s hs hst hsF ↦ ?_, h6⟩
  obtain ⟨h7, h8, v, h9, h10, h11⟩ := h3 s hs (fun _ h ↦ h4 (hst h)) hsF
  refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨h7, ZFSet.pair_mem_prod.mpr
    ⟨h8, nd_mem_omega u⟩⟩, mem_shade.mpr ⟨hs, v, List.nil_prefix, ⟨h9, fun j a b hj ha _ ↦ ?_⟩,
      ?_, h11⟩⟩
  · have := (List.getElem?_eq_some_iff.mp ha).1
    omega
  · rwa [← h9, List.take_length]

/-- **The next stage.** -/
theorem exists_next (S : Setting V B A e Y) (h : ArithModel V θ N)
    (hP : Params N (Cnd V B A e Y) A e) (hB : B ∈ N) (hℓ : IsLine V C Ω B N ℓ)
    (hF : Fast C Ω ℓ (reals N)) (hs : Stage C Ω (Cnd V B A e Y) e N ℓ p w U g G)
    (hDN : D ∈ N) (hD : Open (Cnd V B A e Y) (rndBinSeqs.{u}) D) (hTN : T ∈ N)
    (hT : PosTable C Ω (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) T rndBinSeqs [])
    (hT0 : ∀ s ∈ Cnd V B A e Y, ∃ s' ∈ Cnd V B A e Y, s' ⊆ s ∧ ZFSet.pair s' (nd []) ∈ T)
    (hlN : l ∈ N) (hl : l ∈ aleph1In V) :
    ∃ p' w' U' g' G' F', Stage C Ω (Cnd V B A e Y) e N ℓ p' w' U' g' G' ∧ Marks C ℓ w' F' G' ∧
      p' ⊆ p ∧ U' ⊆ U ∧ Treat (Cnd V B A e Y) A e D T l p' F' w' U' ∧ Leads C ℓ w G w' F' := by
  have hne := h.nonempty
  have h𝒩 := h.arithClosed
  have hle : ∀ a ∈ Cnd V B A e Y, ∀ b ∈ Cnd V B A e Y,
      ZFSet.pair a b ∈ codeLe V (aleph1In V) B A e Y ↔ a ⊆ b :=
    fun a ha b hb ↦ pair_mem_codeLe.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨ha, hb, h⟩⟩
  have hone : rndBinSeqs.{u} ∈ Cnd V B A e Y := mem_codeP.mpr ⟨rndBinSeqs_mem, .inl rfl⟩
  have hord : Preord (Cnd V B A e Y) (codeLe V (aleph1In V) B A e Y) :=
    ⟨fun a ha ↦ (hle a ha a ha).mpr fun _ h ↦ h, fun a ha b hb c hc h1 h2 ↦ (hle a ha c hc).mpr
      fun _ h ↦ (hle b hb c hc).mp h2 ((hle a ha b hb).mp h1 h)⟩
  have hD' : Open (Cnd V B A e Y) p D :=
    ⟨hD.sub, hD.down, fun r hr _ ↦ hD.dense r hr (codeP_subset hr)⟩
  set U₁ := U ∩ ZFSet.prod D ZFSet.omega with hU₁
  have hU₁N : U₁ ∈ N := by
    have := h.omega
    have h1 := prod_mem_submodel h.model hDN this
    have h2 := hs.table
    have h3 := sep_mem_model h.model h2 (R := fun z ↦ z ∈ ZFSet.prod D ZFSet.omega) (by bdef hne)
    convert h3 using 1
    ext z
    rw [ZFSet.mem_inter, ZFSet.mem_sep]
  have hU₁t : Tab C Ω (Cnd V B A e Y) U₁ w.length p := hs.tab.restrict hD.down
  have hTt (n c : ℕ) : Tab C Ω (Cnd V B A e Y) (shade (Cnd V B A e Y) T [] n c) n p :=
    (tab_shade hle hone hT).below (codeP_subset hs.cnd)
  -- A closed list of conditions, a row, and the tree of walks.
  obtain ⟨g', hg', hcl⟩ := exists_closed h hP hU₁N hTN hlN hs.list hs.conds
  obtain ⟨i, hiN, hi1, hi⟩ := exists_index S h hP hB hg' hcl.mem
  obtain ⟨L, hL⟩ := Filter.eventually_atTop.mp (ev_iff.mp (S.tower.1 _ h.model.height_mem i
    (ZFSet.mem_inter.mpr ⟨hiN, hi1⟩)))
  have hrow (j : ℕ) (hj : L ≤ j) : ZFSet.pair i (zfNat (ℓ.num j)) ∈ B :=
    hL _ (hj.trans (hℓ.mono.le_apply)) ((hℓ.marks _).mpr ⟨j, rfl⟩)
  have hO : Ar (reals N) (· ∈ {u | ∃ s, (u, s) ∈ G}) := .ex h𝒩 hs.family
  have hdec : ∀ u x y s, w <+: u → PartitionTight.Part x y → entOf (Cnd V B A e Y) A e U₁ T l g g'
      {q | q ∈ G ∧ w <+: q.1} (u ++ [x]) s y → decOf (Cnd V B A e Y) e U₁ T p g' (u.length + 1) y s
        (u ++ [y]) ∧ ∀ k ∈ s.2, ¬ (sysOf B e i g').dom s.1 k := by
    rintro u x y s hwu hxy ⟨a, ⟨ha, h0⟩, h1⟩
    refine ⟨⟨fun _ h ↦ (hs.att _ _ ha h0).1 (h1.sub h), fun t ht hts hf ↦ ?_⟩,
      fun k hk ↦ not_not.mpr (h1.off k hk)⟩
    have h2 := h1.dcd t ht hts hf
    rw [List.length_append, List.length_singleton] at h2
    exact both_last hU₁t hwu.length_le rfl hxy h2
  have hrich (n c : ℕ) (hn : w.length ≤ n) := rich_sysOf S hcl hi hl hU₁t hTt (c := c) hn
  have hQ := arith_sysOf h hP hg' hcl.mem hB hiN
  have hdA := arDec_decOf h hP hg' hcl.mem hU₁N hTN hs.mem
  obtain ⟨w₁, x, y, h1, h2, h3, h4, h5⟩ := advance (O := {u | ∃ s, (u, s) ∈ G}) h𝒩 hF hℓ.steep hO
    (fun u x hu ⟨s, hs'⟩ ↦ hs.pre u x s hs' hu) hs.meets hQ hdA
    (ar_entOf h hP hg' hcl.mem hU₁N hTN hlN hs.list (hs.family.and h𝒩
      (.listPrefix h𝒩 (.const w) .fst))) hrich
    (fun u s K K' hK ⟨a, ha, h1⟩ ↦ ⟨a, ha, h1.sub, h1.off, fun t ht hts hf ↦ by
      obtain ⟨h2, h3⟩ := ZFSet.mem_inter.mp (h1.dcd t ht hts hf)
      obtain ⟨h4, v, h5, h6, h7, h8⟩ := mem_shade.mp h3
      exact ZFSet.mem_inter.mpr ⟨h2, mem_shade.mpr ⟨h4, v, h5, h6, h7.trans hK, h8⟩⟩, h1.alm⟩)
    hdec
    (fun u ⟨s, hu⟩ hwu b hb m ↦ by
      obtain ⟨x, hx, ⟨a, F⟩, hG⟩ := hs.ext u s hu hwu b hb m
      have hwx : w <+: u ++ [x] := hwu.trans (List.prefix_append _ _)
      obtain ⟨h1, h2, h3⟩ := hs.att _ _ hG hwx
      obtain ⟨K, t, ht, h4⟩ := exists_enter (D := D) S hs.tab (hs.conds a) h1 h2 h3 hD' (T := T)
        (fun s hs' hsp ↦ by
          obtain ⟨s₁, hs₁, h5, h6⟩ := hT0 s hs'
          obtain ⟨s₂, hs₂, h7, v, hv, h8⟩ := hT.exists_length hord hone ⟨b, hb⟩ hs₁
            ((hle _ hs₁ _ hone).mpr (codeP_subset hs₁)) h6 (u ++ [x]).length
          exact ⟨s₂, hs₂, fun _ h ↦ h5 ((hle _ hs₂ _ hs₁).mp h7 h), v, hv, h8⟩)
        (fun s hs' s' hs'' hss v ↦ hT.down s hs' s' hs'' v
          ((hle _ hs' _ hone).mpr (codeP_subset hs')) ((hle _ hs'' _ hs').mpr hss)) hl
      obtain ⟨a₁, ha₁⟩ := hcl.old a
      obtain ⟨a', ha'⟩ := hcl.ext a₁ F (u ++ [x]) (u ++ [x]).length K ⟨t, ht, ha₁ ▸ h4⟩
      exact ⟨x, hx, ⟨_, hG⟩, (a', F), K, a, ⟨hG, hwx⟩, ha₁ ▸ ha'⟩) (max L w.length)
  -- The new stage.
  obtain ⟨a₀, ⟨ha₀, hwx⟩, hr⟩ := h4.ent
  obtain ⟨hd1, hd2⟩ := hdec w₁ x y (st y) h1 h4.part h4.ent
  have hlen : (w₁ ++ [y]).length = w₁.length + 1 := by simp
  have hwn : w.length ≤ w₁.length + 1 := h1.length_le.trans (Nat.le_succ _)
  have hstate {u : Node} (hu : u ∈ walk (sysOf B e i g')
      (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y) (w₁ ++ [y])) :=
    walk_state hu hd1 hd2
  have hwle {u : Node} (hu : u ∈ walk (sysOf B e i g')
      (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y) (w₁ ++ [y])) :=
    walk_le hu (fun _ _ h ↦ h) fun _ _ _ h h' _ hx ↦ h' (h hx)
  have hpos := (hrich _ y hwn).positive hlen.ge hd1 hd2
  refine ⟨cond g' (st y).1, w₁ ++ [y], both (Cnd V B A e Y) U₁ T (w₁.length + 1) y, g',
    walkFam (sysOf B e i g') (decOf (Cnd V B A e Y) e U₁ T p g' (w₁.length + 1) y) (st y)
      (w₁ ++ [y]), (st y).2,
    ⟨?_, hcl.mem _, both_mem h hP hU₁N hTN _ _, hg', ?_, ?_, hcl.mem, ?_, ?_, ?_, ?_⟩, ?_, hd1.1,
    ?_, ⟨hr.off, hr.alm, hd1.2, ?_, y, ?_⟩, ?_⟩
  · have := hP.seqs
    have := h.nat (st y).1
    exact sep_mem_model h.model hP.seqs (by bdef hne)
  · exact ar_walkFam h𝒩 hQ hdA _ _ _ _
  · rw [hlen]
    exact (hU₁t.inter (hTt _ y) hwn).below hd1.1
  · rintro u s' hu -
    obtain ⟨hw, rfl⟩ := mem_walkFam.mp hu
    clear hu
    rename' hw => hu
    obtain ⟨h6, h7⟩ := hstate hu
    exact ⟨(hwle hu).1, fun k hk ↦ not_not.mp (h7 k hk), h6.2⟩
  · rintro u s' hu h0 b hb m
    obtain ⟨hu, -⟩ := mem_walkFam.mp hu
    obtain ⟨z, hz, h6⟩ := hpos.ext u hu h0 b hb m
    exact ⟨z, hz, _, mem_walkFam.mpr ⟨h6, rfl⟩⟩
  · intro u z s' hu h0
    obtain ⟨hu, -⟩ := mem_walkFam.mp hu
    exact ⟨_, mem_walkFam.mpr ⟨walk_prefix hu (List.prefix_append _ _) h0, rfl⟩⟩
  · intro n
    obtain ⟨u, hu, h6⟩ := h5 n
    exact ⟨u, ⟨_, mem_walkFam.mpr ⟨hu, rfl⟩⟩, h6⟩
  · rintro u s' hu - hon
    obtain ⟨hw, rfl⟩ := mem_walkFam.mp hu
    clear hu
    rename' hw => hu
    refine ⟨(hwle hu).2, fun j hj hju ↦ walk_marks (Q := sysOf B e i g') hu hon
      (fun j hj ↦ hrow j (by omega)) hℓ.bound
      (fun k hk hkr ↦ ?_) hj hju⟩
    rw [hlen]
    exact (h4.bound k hk hkr).trans_lt ((h3 w₁.length y h1.length_le (by simp)).2.trans_lt
      (hℓ.bound _))
  · exact fun z hz ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1
  · intro s _ u hsu
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hsu).1).2).1
  · intro s _ u hsu
    obtain ⟨-, v, -, h6, h7, h8⟩ := mem_shade.mp (ZFSet.mem_inter.mp hsu).2
    rw [hlen]
    exact ⟨v, h6, h7, h8⟩
  · refine ⟨h1.trans (List.prefix_append _ _), by have := h1.length_le; omega, h3, w₁ ++ [x], _,
      ha₀, hwx, h3.under ((Under.refl w.length w₁).append h4.part) le_rfl, by simp, rfl⟩

end TopologyByExample.Forcing.OneSidedLines
