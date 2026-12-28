/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Resolved.OKNotT
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer010
import TopologyByExample.Theorems.AlmostDisjointnessPrinciples
import TopologyByExample.OpenProblems.Resolved.Expansions

/-!
# A crowded countable subset of a countably compact space with expansions

Fix a weak P-point `w` of the remainder of the natural numbers, that is, a free ultrafilter such
that for every countable family of other free ultrafilters some member of `w` belongs to none of
them; they exist by a theorem of K. Kunen (*Weak P-points in `N*`*, 1978).

Topologise the set of finite sequences of natural numbers such that every sequence `s` is the
`w`-limit of its one-step extensions. This is a countable crowded space with a base of clopen sets.
View it as a subspace of the space `Z` of all ultrafilters of clopen sets, and let `X` be the least
subset of `Z` which contains it and all `w`-limits of injective sequences in `X`. The space `X` is
countably compact. Because `w` is a weak P-point, the topology of a countable subset of `X` which is
closed under the chosen sequences is determined by these sequences, and every sequence of pairwise
disjoint finite subsets of `X` has a subsequence with pairwise disjoint clopen neighbourhoods. So
`C_p(X)` is `κ`-Fréchet–Urysohn, but `X` has a countable subset which is crowded.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.WeakLimits

/-! ### Trees along an ultrafilter -/

section Tree

variable {C : Type} (w : Ultrafilter ℕ) (y : C → ℕ → C)

/-- A set is clopen when membership of a point is decided by the sequence assigned to the point. -/
def Cl (V : Set C) : Prop := ∀ c, c ∈ V ↔ {m | y c m ∈ V} ∈ w

/-- The points which are reached from `c` along the sets `M b` inside `U`. -/
inductive Reach (M : C → Set C) (U : Set C) (c : C) : C → Prop
  | refl : Reach M U c c
  | step (b : C) (m : ℕ) (hb : Reach M U c b) (hM : y b m ∈ M b) (hU : y b m ∈ U) :
      Reach M U c (y b m)

variable {w y}

private theorem exists_clopen (hw : (w : Filter ℕ) ≤ cofinite) (hy : ∀ c, Function.Injective (y c))
    {M : C → Set C} (hM : ∀ c, {m | y c m ∈ M c} ∈ w) (hd : ∀ b c, b ≠ c → Disjoint (M b) (M c))
    {U : Set C} (hU : ∀ c ∈ U, {m | y c m ∈ U} ∈ w) {c : C} (hc : c ∈ U) :
    ∃ V : Set C, Cl w y V ∧ c ∈ V ∧ V ⊆ U := by
  have hsub {b : C} (hb : Reach y M U c b) : b ∈ U := by
    cases hb with
    | refl => exact hc
    | step b m hb hM hU => exact hU
  refine ⟨{b | Reach y M U c b}, fun b ↦ ⟨fun hb ↦ ?_, fun h ↦ ?_⟩, .refl, fun b ↦ hsub⟩
  · filter_upwards [hM b, hU b (hsub hb)] with m h1 h2 using .step b m hb h1 h2
  · by_contra hb
    have hfin : {m | y b m = c}.Finite := by
      refine Set.Subsingleton.finite fun i hi j hj ↦ hy b (hi.trans hj.symm)
    obtain ⟨m, ⟨h1, h2⟩, h3⟩ := w.nonempty_of_mem
      (inter_mem (inter_mem h (hM b)) (hw hfin.compl_mem_cofinite))
    have h1 : Reach y M U c (y b m) := h1
    have h2 : y b m ∈ M b := h2
    have h3 : y b m ≠ c := h3
    generalize y b m = d at h1 h2 h3
    cases h1 with
    | refl => exact h3 rfl
    | step b' m' hb' hM' hU' =>
      rcases eq_or_ne b b' with rfl | hbb
      · exact hb hb'
      · exact disjoint_left.mp (hd b b' hbb) h2 hM'

/-- The ultrafilters along the sequences of a countable family of points are separated by pairwise
disjoint sets, if `w` is a weak P-point. -/
private theorem exists_disjoint [Countable C] (hw : (w : Filter ℕ) ≤ cofinite)
    (hP : ∀ h : ℕ → Ultrafilter ℕ, (∀ k, (h k : Filter ℕ) ≤ cofinite ∧ h k ≠ w) →
      ∃ S ∈ w, ∀ k, S ∉ h k)
    (hy : ∀ c, Function.Injective (y c)) (hne : ∀ b c, b ≠ c → w.map (y b) ≠ w.map (y c)) :
    ∃ M : C → Set C, (∀ c, {m | y c m ∈ M c} ∈ w) ∧ ∀ b c, b ≠ c → Disjoint (M b) (M c) := by
  classical
  have h1 (c : C) : ∃ S ∈ w, ∀ b, b ≠ c → {m | y b m ∈ y c '' S} ∉ w := by
    let I := {b : C // b ≠ c ∧ range (y c) ∈ w.map (y b)}
    let h : I → Ultrafilter ℕ := fun b ↦ (w.map (y b.val)).comap (hy c) b.property.2
    have hmem (b : I) (S : Set ℕ) : S ∈ h b ↔ {m | y b.val m ∈ y c '' S} ∈ w :=
      Ultrafilter.mem_comap ..
    have hfree (b : I) : (h b : Filter ℕ) ≤ cofinite := by
      intro S hS
      refine (hmem _ S).mpr ?_
      filter_upwards [b.property.2, hw (((mem_cofinite.mp hS).image (y c)).preimage
        (hy b.val).injOn).compl_mem_cofinite] with m h2 h3
      obtain ⟨n, hn⟩ := h2
      refine ⟨n, ?_, hn⟩
      by_contra hnS
      exact h3 ⟨n, hnS, hn⟩
    have hneq (b : I) : h b ≠ w := by
      intro hk
      refine hne _ _ b.property.1 (Ultrafilter.ext fun T ↦ ?_)
      change {m | y b.val m ∈ T} ∈ w ↔ {m | y c m ∈ T} ∈ w
      have h1 := hmem b {m | y c m ∈ T}
      rw [hk] at h1
      rw [h1]
      constructor
      · intro h2
        filter_upwards [h2, b.property.2] with m h3 ⟨n, hn⟩
        exact ⟨n, by rwa [mem_ofPred_eq, hn], hn⟩
      · intro h2
        filter_upwards [h2] with m ⟨n, hn, hnm⟩
        rw [mem_ofPred_eq, ← hnm]
        exact hn
    have hall : ∃ S ∈ w, ∀ b : I, S ∉ h b := by
      rcases isEmpty_or_nonempty I with hI | hI
      · exact ⟨univ, univ_mem, fun b ↦ hI.elim b⟩
      obtain ⟨e, he⟩ := exists_surjective_nat I
      obtain ⟨S, hS, hSh⟩ := hP (fun k ↦ h (e k)) fun k ↦ ⟨hfree (e k), hneq (e k)⟩
      refine ⟨S, hS, fun b ↦ ?_⟩
      obtain ⟨k, rfl⟩ := he b
      exact hSh k
    obtain ⟨S, hS, hSh⟩ := hall
    refine ⟨S, hS, fun b hb h2 ↦ ?_⟩
    have h3 : range (y c) ∈ w.map (y b) := by
      change {m | y b m ∈ range (y c)} ∈ w
      filter_upwards [h2] with m h3 using image_subset_range _ _ h3
    exact hSh ⟨b, hb, h3⟩ ((hmem _ S).mpr h2)
  choose S hS hSb using h1
  obtain ⟨f, hf⟩ := exists_injective_nat C
  refine ⟨fun c ↦ y c '' S c \ ⋃ b ∈ {b | f b < f c}, y b '' S b, fun c ↦ ?_, fun b c hbc ↦ ?_⟩
  · have hfin : {b | f b < f c}.Finite := (finite_Iio (f c)).preimage hf.injOn
    have h2 : (⋂ b ∈ {b | f b < f c}, {m | y c m ∉ y b '' S b}) ∈ w :=
      (biInter_mem hfin).mpr fun b hb ↦ Ultrafilter.compl_mem_iff_notMem.mpr
        (hSb b c fun h ↦ (show f b < f c from hb).ne (congrArg f h.symm))
    filter_upwards [hS c, h2] with m h3 h4
    refine ⟨mem_image_of_mem _ h3, fun h5 ↦ ?_⟩
    obtain ⟨b, hb, h5⟩ := mem_iUnion₂.mp h5
    exact mem_iInter₂.mp h4 b hb h5
  · wlog h : f b < f c generalizing b c
    · exact (this c b hbc.symm ((hf.ne hbc).lt_or_gt.resolve_left h)).symm
    exact disjoint_left.mpr fun x hx hx' ↦ hx'.2 (mem_iUnion₂.mpr ⟨b, h, hx.1⟩)

end Tree

/-! ### The space -/

section Space

variable (w : Ultrafilter ℕ)

/-- The clopen sets of finite sequences. -/
abbrev Code : Type := {G : Set (List ℕ) // Cl w (fun s m ↦ m :: s) G}

/-- The space of all traces on the clopen sets. -/
abbrev Z : Type := Code w → Bool

open Classical in
/-- A finite sequence as a point. -/
noncomputable def pt (s : List ℕ) : Z w := fun G ↦ decide (s ∈ G.val)

open Classical in
/-- The limit of a sequence of points along the ultrafilter. -/
noncomputable def lim (x : ℕ → Z w) : Z w := fun G ↦ decide ({m | x m G = true} ∈ w)

/-- The points obtained in at most `a` steps by taking limits of injective sequences. -/
inductive Stage : Ordinal.{0} → Z w → Prop
  | base (a : Ordinal.{0}) (s : List ℕ) : Stage a (pt w s)
  | limit (a : Ordinal.{0}) (x : ℕ → Z w) (hx : Function.Injective x) (b : ℕ → Ordinal.{0})
      (hb : ∀ m, b m < a) (h : ∀ m, Stage (b m) (x m)) : Stage a (lim w x)

/-- The space: the least set of points closed under limits of injective sequences. -/
abbrev X : Type := {z : Z w // ∃ a, Stage w a z}

/-- The stage at which a point appears. -/
noncomputable def rank (z : Z w) : Ordinal.{0} := sInf {a | Stage w a z}

variable {w}

private theorem pt_apply (s : List ℕ) (G : Code w) : pt w s G = true ↔ s ∈ G.val := by
  simp [pt]

private theorem lim_apply (x : ℕ → Z w) (G : Code w) :
    lim w x G = true ↔ {m | x m G = true} ∈ w := by
  simp [lim]

private theorem ext_true {z z' : Z w} (h : ∀ G, z G = true ↔ z' G = true) : z = z' :=
  funext fun G ↦ Bool.eq_iff_iff.mpr (h G)

private theorem lim_pt (s : List ℕ) : lim w (fun m ↦ pt w (m :: s)) = pt w s := by
  refine ext_true fun G ↦ ?_
  rw [lim_apply, pt_apply, G.property s]
  simp only [pt_apply]

private theorem pt_injective (hw : (w : Filter ℕ) ≤ cofinite) : Function.Injective (pt w) := by
  intro s t h
  by_contra hst
  obtain ⟨V, hV, hs, hsub⟩ := exists_clopen (w := w) (y := fun (s : List ℕ) m ↦ m :: s)
    (M := fun s ↦ range fun m ↦ m :: s) (U := {t}ᶜ) (c := s) hw
    (fun c m n h ↦ (List.cons.inj h).1)
    (fun c ↦ mem_of_superset univ_mem fun m _ ↦ mem_range_self m) (fun b c hbc ↦ by
      refine disjoint_left.mpr ?_
      rintro _ ⟨m, rfl⟩ ⟨n, hn⟩
      exact hbc (List.cons.inj hn).2.symm) (fun c _ ↦ by
      refine hw (mem_cofinite.mpr (Set.Subsingleton.finite fun m hm n hn ↦ ?_))
      have hm : m :: c = t := by simpa using hm
      have hn : n :: c = t := by simpa using hn
      exact (List.cons.inj (hm.trans hn.symm)).1) hst
  have h1 := (pt_apply s ⟨V, hV⟩).mpr hs
  rw [h] at h1
  exact hsub ((pt_apply t ⟨V, hV⟩).mp h1) rfl

/-- A finite sequence as a point of the space. -/
private noncomputable def base (w : Ultrafilter ℕ) (s : List ℕ) : X w := ⟨pt w s, 0, .base 0 s⟩

/-- A sequence that defines a point of the space. -/
private structure Defines (c : X w) (y : ℕ → X w) : Prop where
  injective : Function.Injective y
  lim_eq : lim w (fun m ↦ (y m).val) = c.val
  cases : (∃ s, c = base w s ∧ ∀ m, y m = base w (m :: s)) ∨
    ∀ m, rank w (y m).val < rank w c.val

private theorem exists_defines (hw : (w : Filter ℕ) ≤ cofinite) (c : X w) :
    ∃ y, Defines c y := by
  by_cases h : ∃ s, c = base w s
  · obtain ⟨s, rfl⟩ := h
    refine ⟨fun m ↦ base w (m :: s), fun m n h ↦ ?_, lim_pt s, .inl ⟨s, rfl, fun _ ↦ rfl⟩⟩
    exact (List.cons.inj (pt_injective hw (congrArg Subtype.val h))).1
  · have hr : Stage w (rank w c.val) c.val := csInf_mem (s := {a | Stage w a c.val}) c.property
    generalize hz : c.val = z at hr
    generalize ha : rank w c.val = a at hr
    rw [hz] at ha
    rw [ha] at hr
    cases hr with
    | base _ s => exact (h ⟨s, Subtype.ext hz⟩).elim
    | limit _ x hx b hb hs =>
      refine ⟨fun m ↦ ⟨x m, b m, hs m⟩, fun m n h ↦ hx (congrArg Subtype.val h), hz.symm,
        .inr fun m ↦ ?_⟩
      rw [hz, ha]
      exact (csInf_le' (s := {a | Stage w a (x m)}) (hs m)).trans_lt (hb m)

/-! ### Countable closed subsets -/

/-- Every countable set is contained in a countable set which contains the finite sequences and is
closed under the defining sequences. -/
private theorem exists_closed (Y : X w → ℕ → X w) {S : Set (X w)} (hS : S.Countable) :
    ∃ C : Set (X w), C.Countable ∧ S ⊆ C ∧ (∀ s, base w s ∈ C) ∧ ∀ c ∈ C, ∀ m, Y c m ∈ C := by
  let P : X w × List ℕ → X w := fun q ↦ q.2.foldr (fun m c ↦ Y c m) q.1
  refine ⟨P '' ((S ∪ range (base w)) ×ˢ univ), ?_, fun c hc ↦ ⟨(c, []), ⟨Or.inl hc, trivial⟩, rfl⟩,
    fun s ↦ ⟨(base w s, []), ⟨Or.inr ⟨s, rfl⟩, trivial⟩, rfl⟩, ?_⟩
  · exact ((hS.union (countable_range _)).prod countable_univ).image P
  · rintro _ ⟨⟨c, l⟩, ⟨hc, -⟩, rfl⟩ m
    exact ⟨(c, m :: l), ⟨hc, trivial⟩, rfl⟩

section Countable

variable {Y : X w → ℕ → X w} (hY : ∀ c, Defines c (Y c)) {C : Set (X w)}
  (hbase : ∀ s, base w s ∈ C) (hcl : ∀ c ∈ C, ∀ m, Y c m ∈ C)

/-- The defining sequence of a point of a closed set, as a sequence in the closed set. -/
private def seq (Y : X w → ℕ → X w) {C : Set (X w)} (hcl : ∀ c ∈ C, ∀ m, Y c m ∈ C) :
    C → ℕ → C := fun c m ↦ ⟨Y c.val m, hcl _ c.property m⟩

include hY hbase in
/-- A clopen subset of a closed countable set is decided by a clopen set of finite sequences. -/
private theorem exists_code (hw : (w : Filter ℕ) ≤ cofinite) {V : Set C}
    (hV : Cl w (seq Y hcl) V) : ∃ G : Code w, ∀ c : C, c ∈ V ↔ c.val.val G = true := by
  have hs (s m) : seq Y hcl ⟨base w s, hbase s⟩ m = ⟨base w (m :: s), hbase _⟩ := by
    refine Subtype.ext ?_
    rcases (hY (base w s)).cases with ⟨t, h1, h2⟩ | h
    · have : s = t := pt_injective hw (congrArg Subtype.val h1)
      subst this
      exact h2 m
    · have h0 : rank w (base w s).val = 0 :=
        nonpos_iff_eq_zero.mp (csInf_le' (s := {a | Stage w a (pt w s)}) (.base 0 s))
      exact (not_lt_zero (h0 ▸ h m)).elim
  let G : Code w := ⟨{s | ⟨base w s, hbase s⟩ ∈ V}, fun s ↦ by
    refine (hV _).trans ?_
    simp only [hs]
    rfl⟩
  refine ⟨G, fun c ↦ ?_⟩
  obtain ⟨a, ha⟩ : ∃ a, rank w c.val.val = a := ⟨_, rfl⟩
  induction a using WellFoundedLT.induction generalizing c with
  | ind a ih =>
    rcases (hY c.val).cases with ⟨s, h1, -⟩ | h
    · have hc : c = ⟨base w s, hbase s⟩ := Subtype.ext h1
      rw [hc]
      exact (pt_apply s G).symm
    · rw [hV c, ← (hY c.val).lim_eq, lim_apply]
      have hiff (m : ℕ) : seq Y hcl c m ∈ V ↔ (Y c.val m).val G = true :=
        ih _ (ha ▸ h m) (seq Y hcl c m) rfl
      simp only [hiff]

include hY hbase in
/-- A subset of a closed countable set which is avoided by all defining sequences is discrete, by
means of clopen sets of finite sequences. -/
private theorem exists_isolating (hw : (w : Filter ℕ) ≤ cofinite)
    (hP : ∀ h : ℕ → Ultrafilter ℕ, (∀ k, (h k : Filter ℕ) ≤ cofinite ∧ h k ≠ w) →
      ∃ S ∈ w, ∀ k, S ∉ h k) (hC : C.Countable) {E : Set C}
    (hE : ∀ c, {m | seq Y hcl c m ∈ E} ∉ w) (e : C) :
    ∃ G : Code w, ∀ c ∈ E, c.val.val G = true ↔ c = e := by
  have := hC.to_subtype
  have hinj (c : C) : Function.Injective (seq Y hcl c) := fun m n h ↦
    (hY c.val).injective (congrArg Subtype.val h)
  have hne (b c : C) (hbc : b ≠ c) : w.map (seq Y hcl b) ≠ w.map (seq Y hcl c) := by
    intro h
    refine hbc (Subtype.ext (Subtype.ext (ext_true fun G ↦ ?_)))
    rw [← (hY b.val).lim_eq, ← (hY c.val).lim_eq, lim_apply, lim_apply]
    exact iff_of_eq (congrArg (fun u : Ultrafilter C ↦ {d : C | d.val.val G = true} ∈ u) h)
  obtain ⟨M, hM, hd⟩ := exists_disjoint hw hP hinj hne
  obtain ⟨V, hV, heV, hVU⟩ := exists_clopen (U := {e} ∪ Eᶜ) (c := e) hw hinj hM hd (fun c _ ↦ by
    filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr (hE c)] with m hm using Or.inr hm)
    (Or.inl rfl)
  obtain ⟨G, hG⟩ := exists_code hY hbase hcl hw hV
  refine ⟨G, fun c hc ↦ (hG c).symm.trans ⟨fun h ↦ ?_, fun h ↦ h ▸ heV⟩⟩
  exact (hVU h).resolve_right fun h ↦ h hc

end Countable

/-! ### Expansions and countable compactness -/

private theorem isClopen_apply (G : Code w) : IsClopen {x : X w | x.val G = true} :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply G).comp continuous_subtypeVal)

private theorem hasExpansions (hw : (w : Filter ℕ) ≤ cofinite)
    (hP : ∀ h : ℕ → Ultrafilter ℕ, (∀ k, (h k : Filter ℕ) ≤ cofinite ∧ h k ≠ w) →
      ∃ S ∈ w, ∀ k, S ∉ h k) : Expansions.HasExpansions (X w) := by
  classical
  intro S hS hd
  choose Y hY using exists_defines hw
  obtain ⟨C, hC, hSC, hbase, hcl⟩ := exists_closed Y (countable_iUnion fun n ↦ (hS n).countable)
  have := hC.to_subtype
  -- choose an infinite set of indices which is avoided by all points of the closed set
  let B : (ℕ → Bool) → Set ℕ := fun r ↦ Encodable.encode '' AlmostDisjointnessPrinciples.branchSet r
  let T : (ℕ → Bool) → Set C := fun r ↦ {c | ∃ n ∈ B r, c.val ∈ S n}
  have hsub (c : C) : {r | {m | seq Y hcl c m ∈ T r} ∈ w}.Subsingleton := by
    intro r hr r' hr'
    by_contra hne
    have hfin : (B r ∩ B r').Finite := by
      rw [← image_inter Encodable.encode_injective]
      exact (AlmostDisjointnessPrinciples.branchSet_almostDisjoint hne).image _
    have h1 : {m | seq Y hcl c m ∈ T r ∩ T r'} ⊆
        Y c.val ⁻¹' ⋃ n ∈ B r ∩ B r', S n := by
      rintro m ⟨⟨n, hn, h2⟩, ⟨n', hn', h3⟩⟩
      have : n = n' := by
        by_contra hnn
        exact disjoint_left.mp (hd n n' hnn) h2 h3
      subst this
      exact mem_biUnion ⟨hn, hn'⟩ h2
    have h2 := ((hfin.biUnion fun n _ ↦ hS n).preimage (hY c.val).injective.injOn).subset h1
    exact Ultrafilter.compl_notMem_iff.mpr (inter_mem hr hr') (hw h2.compl_mem_cofinite)
  obtain ⟨r, hr⟩ : ∃ r, ∀ c : C, {m | seq Y hcl c m ∈ T r} ∉ w := by
    by_contra! h
    have hunc : Uncountable (ℕ → Bool) := Cardinal.aleph0_lt_mk_iff.mp (by
      rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat]
      exact Cardinal.cantor _)
    refine not_countable (α := ℕ → Bool) (countable_univ_iff.mp ?_)
    refine (countable_iUnion fun c : C ↦ (hsub c).countable).mono fun r _ ↦ ?_
    obtain ⟨c, hc⟩ := h r
    exact mem_iUnion.mpr ⟨c, hc⟩
  choose g hg using exists_isolating hY hbase hcl hw hP hC hr
  obtain ⟨f, hf⟩ := exists_injective_nat C
  let O : C → Set (X w) := fun e ↦ {x | x.val (g e) = true} ∩
    ⋂ e' ∈ {e' | f e' < f e}, {x | x.val (g e') = true}ᶜ
  have hO (e : C) : IsClopen (O e) := (isClopen_apply _).inter
    (((finite_Iio (f e)).preimage hf.injOn).isClopen_biInter fun e' _ ↦ (isClopen_apply _).compl)
  refine ⟨B r, fun n ↦ ⋃ e ∈ {e : C | n ∈ B r ∧ e.val ∈ S n}, O e, ?_, fun n ↦ ?_,
    fun n hn x hx ↦ ?_, fun m _ n _ hmn ↦ ?_⟩
  · exact (AlmostDisjointnessPrinciples.branchSet_infinite r).image Encodable.encode_injective.injOn
  · refine Finite.isClopen_biUnion ?_ fun e _ ↦ hO e
    exact ((hS n).preimage Subtype.val_injective.injOn).subset fun e he ↦ he.2
  · let e : C := ⟨x, hSC (mem_iUnion.mpr ⟨n, hx⟩)⟩
    have he : e ∈ T r := ⟨n, hn, hx⟩
    refine mem_biUnion (x := e) ⟨hn, hx⟩ ⟨(hg e e he).mpr rfl, mem_iInter₂.mpr fun e' he' h ↦ ?_⟩
    have := (hg e' e he).mp h
    exact (show f e' < f e from he').ne (congrArg f this.symm)
  · refine disjoint_left.mpr fun x hx hx' ↦ ?_
    obtain ⟨e, he, hxe⟩ := mem_iUnion₂.mp hx
    obtain ⟨e', he', hxe'⟩ := mem_iUnion₂.mp hx'
    have hne : e ≠ e' := by
      rintro rfl
      exact disjoint_left.mp (hd m n hmn) he.2 he'.2
    rcases (hf.ne hne).lt_or_gt with h | h
    · exact mem_iInter₂.mp hxe'.2 e h hxe.1
    · exact mem_iInter₂.mp hxe.2 e' h hxe'.1

/-- A sequence converges along the ultrafilter to its limit. -/
private theorem tendsto_lim {x : ℕ → X w} {p : X w} (h : lim w (fun m ↦ (x m).val) = p.val) :
    Tendsto x w (𝓝 p) := by
  refine tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun G ↦ ?_)
  rw [nhds_discrete, tendsto_pure, ← h]
  by_cases hG : {m | (x m).val G = true} ∈ w
  · rw [(lim_apply _ G).mpr hG]
    exact hG
  · have h1 : lim w (fun m ↦ (x m).val) G = false := by
      rw [← Bool.not_eq_true, lim_apply]
      exact hG
    rw [h1]
    filter_upwards [Ultrafilter.compl_mem_iff_notMem.mpr hG] with m hm
    exact Bool.not_eq_true _ ▸ hm

/-- The limit of an injective sequence in a set is an accumulation point. -/
private theorem accPt (hw : (w : Filter ℕ) ≤ cofinite) {Y : Type} [TopologicalSpace Y] {x : ℕ → Y}
    (hx : Function.Injective x) {p : Y} (h : Tendsto x w (𝓝 p)) {S : Set Y} (hS : ∀ m, x m ∈ S) :
    AccPt p (𝓟 S) := by
  refine accPt_iff_nhds.mpr fun U hU ↦ ?_
  have h1 : {m | x m = p}.Finite :=
    Set.Subsingleton.finite fun m hm n hn ↦ hx (hm.trans hn.symm)
  obtain ⟨m, h2, h3⟩ := w.nonempty_of_mem (inter_mem (h hU) (hw h1.compl_mem_cofinite))
  exact ⟨x m, ⟨h2, hS m⟩, h3⟩

private theorem countablyCompact (hw : (w : Filter ℕ) ≤ cofinite) :
    CountablyCompactSpace (X w) := by
  refine ⟨isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun S _ hS ↦ ?_⟩
  have := hS.to_subtype
  let x : ℕ → X w := fun n ↦ (Infinite.natEmbedding S n).val
  have hx : Function.Injective x :=
    Subtype.val_injective.comp (Infinite.natEmbedding S).injective
  choose b hb using fun n ↦ (x n).property
  let p : X w := ⟨lim w fun m ↦ (x m).val, ⨆ m, Order.succ (b m), .limit _ _
    (Subtype.val_injective.comp hx) b (fun m ↦ (Order.lt_succ (b m)).trans_le
      (Ordinal.le_iSup (fun m ↦ Order.succ (b m)) m)) hb⟩
  exact ⟨p, trivial, accPt hw hx (tendsto_lim rfl) fun m ↦ (Infinite.natEmbedding S m).property⟩

/-- The finite sequences form a crowded countable subset. -/
private theorem not_scattered (hw : (w : Filter ℕ) ≤ cofinite) :
    ¬ ScatteredSpace (range (base w)) := by
  intro h
  have hinj : Function.Injective (base w) := fun s t h ↦
    pt_injective hw (congrArg Subtype.val h)
  have hp : Preperfect (univ : Set (range (base w))) := by
    rintro ⟨_, s, rfl⟩ -
    refine accPt hw (x := fun m ↦ ⟨base w (m :: s), mem_range_self _⟩) (fun m n h ↦ ?_)
      (tendsto_subtype_rng.mpr (tendsto_lim (lim_pt s))) fun _ ↦ trivial
    exact (List.cons.inj (hinj (congrArg Subtype.val h))).1
  exact (h.eq_empty_of_preperfect _ hp).subset (mem_univ ⟨base w [], mem_range_self _⟩)

end Space

/-- TBE-OP-3141: there is a countably compact Tychonoff space `X` with a countable subset which is
not scattered such that `C_p(X)` is `κ`-Fréchet–Urysohn. -/
public theorem op3141 :
    ¬ QagtPartQ3.TkachukCountablyCompactCpKappaFrechetImpliesCountableScattered := by
  intro h
  obtain ⟨w, hw, hOK, -⟩ := OKNotT.exists_ok_not_tPoint
  have : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  have hP := Solutions.TbeOp0276.IsOKUltrafilter.exists_mem_not_mem hOK
  exact not_scattered hw (h (X w) inferInstance (countablyCompact hw)
    (Expansions.isKappaFrechetUrysohn (hasExpansions hw hP)) _ (countable_range _))

end TopologyByExample.OpenProblems.Resolved.WeakLimits
